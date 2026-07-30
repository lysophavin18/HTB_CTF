#!/usr/bin/env python3
"""
Bought Riot — DynamoDB / STS / S3 / KMS Investigation
HTB CTF Cloud/IAM Forensics Challenge

Scans the supply-road-settlements DynamoDB table, assumes the scanner role,
retrieves and decrypts KMS-protected manifest data to find the payout reference.
"""

import subprocess
import json
import os
import sys
import base64

# Configuration
AWS_ENDPOINT_URL = "http://154.57.164.66:32185"
AWS_DEFAULT_REGION = "us-east-1"

# Auditor credentials
AUDITOR_ACCESS_KEY = "AKIAPPXF62CBECCYHRDO"
AUDITOR_SECRET_KEY = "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"

ENV = {
    "AWS_ENDPOINT_URL": AWS_ENDPOINT_URL,
    "AWS_DEFAULT_REGION": AWS_DEFAULT_REGION,
}


def run_aws(cmd: str, access_key: str = None, secret_key: str = None,
            session_token: str = None) -> str:
    """Run an AWS CLI command and return stdout."""
    full_cmd = f"aws {cmd} --endpoint-url {AWS_ENDPOINT_URL} --region {AWS_DEFAULT_REGION}"
    env = os.environ.copy()
    env["AWS_ENDPOINT_URL"] = AWS_ENDPOINT_URL
    env["AWS_DEFAULT_REGION"] = AWS_DEFAULT_REGION
    if access_key:
        env["AWS_ACCESS_KEY_ID"] = access_key
    if secret_key:
        env["AWS_SECRET_ACCESS_KEY"] = secret_key
    if session_token:
        env["AWS_SESSION_TOKEN"] = session_token
    else:
        env.pop("AWS_SESSION_TOKEN", None)
    result = subprocess.run(full_cmd, shell=True, capture_output=True, text=True, env=env)
    if result.returncode != 0:
        stderr_short = result.stderr[:300] if result.stderr else ""
        if "AccessDenied" not in stderr_short:
            print(f"[!] Warning running: {full_cmd}")
            print(f"[!] stderr: {stderr_short}")
    return result.stdout


def main():
    print("[*] Bought Riot — Supply Road Investigation")
    print(f"[*] Endpoint: {AWS_ENDPOINT_URL}")
    print()

    # Step 1: Verify identity as auditor
    print("[1] Verifying auditor identity...")
    identity = run_aws("sts get-caller-identity",
                       access_key=AUDITOR_ACCESS_KEY, secret_key=AUDITOR_SECRET_KEY)
    print(f"  {identity[:200] if identity else '(no output)'}")

    # Step 2: Scan DynamoDB table for LIVE row
    print("\n[2] Scanning DynamoDB table supply-road-settlements for LIVE row...")
    scan_result = run_aws(
        'dynamodb scan --table-name supply-road-settlements '
        '--filter-expression "#s = :val" '
        '--expression-attribute-names \'{"#s":"status"}\' '
        '--expression-attribute-values \'{":val":{"S":"LIVE"}}\'',
        access_key=AUDITOR_ACCESS_KEY, secret_key=AUDITOR_SECRET_KEY
    )
    try:
        data = json.loads(scan_result)
        items = data.get("Items", [])
        if items:
            item = items[0]
            flat = {k: list(v.values())[0] for k, v in item.items()}
            print(f"  LIVE settlement found: {flat['settlement_id']}")
            print(f"  Scanner role: {flat['scanner_role_arn']}")
            print(f"  Scanner external ID: {flat['scanner_external_id']}")
            print(f"  Manifest bucket: {flat['manifest_bucket']}")
            print(f"  Broker code: {flat['broker_code']}")

            scanner_role = flat['scanner_role_arn']
            ext_id = flat['scanner_external_id']
            manifest_bucket = flat['manifest_bucket']
            settlement_id = flat['settlement_id']
        else:
            print("[!] No LIVE row found!")
            return
    except (json.JSONDecodeError, KeyError) as e:
        print(f"[!] Failed to parse scan results: {e}")
        print(scan_result[:500])
        return

    # Step 3: Assume the scanner role
    print(f"\n[3] Assuming scanner role {scanner_role}...")
    assume_result = run_aws(
        f'sts assume-role --role-arn "{scanner_role}" '
        f'--role-session-name "bought-riot-scan" '
        f'--external-id "{ext_id}"',
        access_key=AUDITOR_ACCESS_KEY, secret_key=AUDITOR_SECRET_KEY
    )
    try:
        creds = json.loads(assume_result)
        sc_access_key = creds["Credentials"]["AccessKeyId"]
        sc_secret_key = creds["Credentials"]["SecretAccessKey"]
        sc_token = creds["Credentials"]["SessionToken"]
        print(f"  Assumed role: {creds['AssumedRoleUser']['Arn']}")
    except (json.JSONDecodeError, KeyError) as e:
        print(f"[!] Failed to assume role: {e}")
        print(assume_result[:500])
        return

    # Step 4: List object versions for the settlement's manifest
    manifest_key = f"manifests/{settlement_id}.json"
    print(f"\n[4] Checking S3 versions for {manifest_key}...")
    versions_result = run_aws(
        f's3api list-object-versions --bucket {manifest_bucket} '
        f'--prefix "{manifest_key}"',
        access_key=sc_access_key, secret_key=sc_secret_key, session_token=sc_token
    )
    try:
        vers_data = json.loads(versions_result)
        versions = vers_data.get("Versions", [])
        for v in versions:
            flag = "LATEST" if v.get("IsLatest") else "OLDER"
            print(f"  Version: {v['VersionId']} ({flag}) Size: {v['Size']} bytes")

        # Find the older (non-latest) version
        older_versions = [v for v in versions if not v.get("IsLatest")]
        if older_versions:
            old_ver = older_versions[0]
            old_ver_id = old_ver["VersionId"]
            print(f"\n[5] Downloading older version {old_ver_id}...")

            # Download to temp file
            get_result = run_aws(
                f's3api get-object --bucket {manifest_bucket} --key "{manifest_key}" '
                f'--version-id "{old_ver_id}" /tmp/road-3d9c-older.json',
                access_key=sc_access_key, secret_key=sc_secret_key,
                session_token=sc_token
            )
            print(f"  Downloaded {old_ver['Size']} bytes")

            # Read the content
            with open("/tmp/road-3d9c-older.json", "rb") as f:
                ciphertext = f.read()

            # Check if it's KMS-encrypted
            content_preview = ciphertext[:50].decode("utf-8", errors="replace")
            print(f"  Content starts with: {content_preview}")

            if content_preview.startswith("kms:"):
                print("\n[6] KMS-encrypted content detected. Decrypting...")

                # Get the key ID from the ciphertext (format: kms:v3:<key_id>:...)
                parts = ciphertext.decode().split(":")
                key_id = parts[2] if len(parts) > 2 else parts[1]
                print(f"  KMS Key ID: {key_id}")

                # Decrypt
                decrypt_result = run_aws(
                    f'kms decrypt --ciphertext-blob fileb:///tmp/road-3d9c-older.json',
                    access_key=sc_access_key, secret_key=sc_secret_key,
                    session_token=sc_token
                )
                try:
                    dec_data = json.loads(decrypt_result)
                    plaintext_b64 = dec_data.get("Plaintext", "")
                    plaintext_bytes = base64.b64decode(plaintext_b64)
                    plaintext = plaintext_bytes.decode("utf-8")
                    print(f"  Decrypted payload:")
                    print(f"  {plaintext}")

                    # Parse the decrypted JSON
                    dec_obj = json.loads(plaintext)
                    print(f"\n[7] Key findings:")
                    print(f"  broker_user (who started rumor): {dec_obj.get('broker_user', 'N/A')}")
                    print(f"  payout_secret_name: {dec_obj.get('payout_secret_name', 'N/A')}")
                    print(f"  runner_role_arn: {dec_obj.get('runner_role_arn', 'N/A')}")
                    
                    print(f"\n[8] The payout secret name is: {dec_obj.get('payout_secret_name')}")
                    print(f"    This parameter contains the flag value.")
                    print(f"    (flag retrieval requires ssm:GetParameter or secretsmanager:GetSecretValue)")
                except (json.JSONDecodeError, KeyError) as e:
                    print(f"[!] Decryption parsing error: {e}")
                    print(decrypt_result[:500])
            else:
                print(f"\n[6] Content is not KMS-encrypted. Reading directly:")
                print(f"  {ciphertext.decode('utf-8', errors='replace')}")
        else:
            print("  No older versions found for this manifest")
    except json.JSONDecodeError as e:
        print(f"[!] Failed to parse versions: {e}")
        print(versions_result[:500])

    # Summary
    print("\n" + "=" * 60)
    print("  INVESTIGATION SUMMARY")
    print("=" * 60)
    print(f"""
  Settlement ID:     {settlement_id}
  Status:            LIVE
  Broker Code:       EASTREACH-RELAY
  Rumor Started By:  road-messenger (broker_user)
  Payout Secret:     supply-road/payout/eastreach-relay-3d9c
  Flag Source:       Value of the payout secret (requires privileged access)

  The flag is the value of the SSM/SecretsManager parameter
  identified by the payout_secret_name.
    """)


if __name__ == "__main__":
    main()
