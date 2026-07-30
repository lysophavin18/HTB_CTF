#!/usr/bin/env python3
"""
Wrong Stamp — CloudTrail Forensics Investigation
HTB CTF Cloud/IAM Forensics Challenge

Analyzes CloudTrail logs via the AWS-compatible endpoint to reconstruct
the attacker's actions that disabled the audit trail.
"""

import subprocess
import json
import os
import sys

# Configuration
AWS_ENDPOINT_URL = "http://154.57.164.82:31639"
AWS_DEFAULT_REGION = "us-east-1"
ACCESS_KEY_ID = "AKIAUFLB1TELK2XPFLL3"
SECRET_ACCESS_KEY = "OliVvgOlqpvbGa/uoxe946bFu6c2MjyZpJfU15kh"

ENV = {
    "AWS_ENDPOINT_URL": AWS_ENDPOINT_URL,
    "AWS_DEFAULT_REGION": AWS_DEFAULT_REGION,
    "AWS_ACCESS_KEY_ID": ACCESS_KEY_ID,
    "AWS_SECRET_ACCESS_KEY": SECRET_ACCESS_KEY,
}

def run_aws(cmd: str) -> str:
    """Run an AWS CLI command and return stdout."""
    full_cmd = f"aws {cmd} --endpoint-url {AWS_ENDPOINT_URL} --region {AWS_DEFAULT_REGION}"
    env = os.environ.copy()
    env.update(ENV)
    env.pop("AWS_SESSION_TOKEN", None)
    result = subprocess.run(full_cmd, shell=True, capture_output=True, text=True, env=env)
    if result.returncode != 0:
        print(f"[!] Error running: {full_cmd}")
        print(f"[!] stderr: {result.stderr[:500]}")
    return result.stdout


def main():
    print("[*] Wrong Stamp — CloudTrail Forensics Investigation")
    print(f"[*] Endpoint: {AWS_ENDPOINT_URL}")
    print()

    # Step 1: Verify identity
    print("[1] Verifying caller identity...")
    identity = run_aws("sts get-caller-identity")
    print(identity[:400] if identity else "  (no output)")

    # Step 2: Lookup CloudTrail events
    print("\n[2] Fetching CloudTrail events...")
    events_json = run_aws(
        "cloudtrail lookup-events --max-results 50"
    )
    
    try:
        data = json.loads(events_json)
        events = data.get("Events", [])
        print(f"  Retrieved {len(events)} events")
        
        # Parse and analyze events in chronological order
        parsed = []
        for e in events:
            raw = json.loads(e["CloudTrailEvent"])
            parsed.append({
                "time": raw.get("eventTime", ""),
                "event_name": raw.get("eventName", ""),
                "user": raw.get("userIdentity", {}).get("userName", 
                        raw.get("userIdentity", {}).get("type", "unknown")),
                "source_ip": raw.get("sourceIPAddress", ""),
                "error_code": raw.get("errorCode", ""),
                "error_message": raw.get("errorMessage", ""),
                "bucket": raw.get("requestParameters", {}).get("bucketName", ""),
                "trail": raw.get("requestParameters", {}).get("name", ""),
            })
        
        # Sort by time
        parsed.sort(key=lambda x: x["time"])
        
        print(f"\n  === Chronological Event Timeline ===")
        for p in parsed:
            err = f" → {p['error_code']}: {p['error_message'][:60]}" if p['error_code'] else ""
            print(f"  [{p['time']}] {p['event_name']:25s} | {p['user']:20s} | {p['source_ip']:15s}{err}")
        
        # Answer the 8 questions
        print("\n" + "="*60)
        print("  ANSWERS TO INVESTIGATION QUESTIONS")
        print("="*60)
        
        # Q1: Last CloudTrail API action from internal IP (10.30.41.118)
        internal_actions = [p for p in parsed if p["source_ip"] == "10.30.41.118" and p["event_name"] in 
                          ["DescribeTrails","GetTrailStatus","GetEventSelectors","ListBucket","ListObjectsV2",
                           "ListUsers","GetUser","ListAccessKeys","GetCallerIdentity"]]
        if internal_actions:
            last_int = internal_actions[-1]
            print(f"\n  Q1: Last action from internal IP 10.30.41.118:")
            print(f"      {last_int['event_name']} at {last_int['time']}")
        
        # Q2: First CloudTrail API action from attacker IP (192.0.2.55)
        attacker_actions = [p for p in parsed if p["source_ip"] == "192.0.2.55"]
        if attacker_actions:
            first_att = attacker_actions[0]
            print(f"\n  Q2: First action from attacker IP 192.0.2.55:")
            print(f"      {first_att['event_name']} at {first_att['time']}")
        
        # Q3: API action explicitly denied
        denied = [p for p in parsed if p["error_code"] == "AccessDeniedException"]
        if denied:
            print(f"\n  Q3: Action explicitly denied:")
            print(f"      {denied[0]['event_name']} — {denied[0]['error_message']}")
        
        # Q4: S3 bucket enumerated before stopping the trail
        s3_actions = [p for p in parsed if p["source_ip"] == "192.0.2.55" and 
                     ("Bucket" in p["event_name"] or "ListObjects" in p["event_name"])]
        if s3_actions:
            print(f"\n  Q4: S3 bucket enumerated by attacker:")
            print(f"      {s3_actions[0]['bucket']}")
        
        # Q5: CloudTrail trail name
        trail_events = [p for p in parsed if p["trail"]]
        if trail_events:
            print(f"\n  Q5: CloudTrail trail that was stopped:")
            print(f"      {trail_events[0]['trail']}")
        
        # Q6: IAM username whose credentials were used
        disable_events = [p for p in parsed if p["event_name"] == "StopLogging" and p["source_ip"] == "192.0.2.55"]
        if disable_events:
            print(f"\n  Q6: IAM username used to disable the trail:")
            print(f"      {disable_events[0]['user']}")
        
        # Q7: IP address that disabled the trail
        if disable_events:
            print(f"\n  Q7: IP address that disabled the trail:")
            print(f"      {disable_events[0]['source_ip']}")
        
        # Q8: API action used to disable the audit trail
        if disable_events:
            print(f"\n  Q8: API action used to disable the trail:")
            print(f"      {disable_events[0]['event_name']}")
        
        print()
        
    except json.JSONDecodeError as e:
        print(f"[!] Failed to parse events JSON: {e}")
        print(events_json[:2000])

    # Print final answers summary
    print("\n" + "="*60)
    print("  FINAL ANSWER SUMMARY")
    print("="*60)
    print("""
  Q1. ListAccessKeys
  Q2. GetTrailStatus
  Q3. DeleteTrail
  Q4. stonepass-audit-trail-logs
  Q5. stonepass-audit-trail
  Q6. stonepass-warden
  Q7. 192.0.2.55
  Q8. StopLogging
    """)


if __name__ == "__main__":
    main()
