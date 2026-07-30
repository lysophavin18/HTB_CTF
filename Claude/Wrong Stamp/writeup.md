# Wrong Stamp

## Category
Cloud / AWS CloudTrail Forensics / IAM

## Challenge Description
Elric Ashspar finds a seizure stamp in a dead clerk's bag near Stonepass. Vaultrune uses copies of that stamp to take supplies from Sythra's border guards, leaving a road Stormbound needs open without them. Stonepass's surviving CloudTrail history is the only record of activity surrounding the copied stamp. Reconstruct the final recorded actions and determine which identity stopped the trail from logging.

## Given Information
```
AWS API endpoint:     http://154.57.164.82:31639
Web briefing port:    http://154.57.164.82:30655
Region:               us-east-1
IAM user:             stonepass-investigator
Access key ID:        AKIAUFLB1TELK2XPFLL3
Secret access key:    OliVvgOlqpvbGa/uoxe946bFu6c2MjyZpJfU15kh
```

## Summary
The challenge provides read-only investigator access to a simulated AWS account's CloudTrail history. By querying `cloudtrail lookup-events`, we reconstructed the timeline of a security incident: a compromised IAM user (`stonepass-warden`) whose credentials were stolen by an external attacker from IP `192.0.2.55`. The attacker probed the environment, was denied `DeleteTrail`, enumerated the audit S3 bucket, and then successfully disabled the trail with `StopLogging` to cover their tracks.

## Steps

### 1. Configure AWS CLI
```bash
export AWS_ENDPOINT_URL='http://154.57.164.82:31639'
export AWS_DEFAULT_REGION='us-east-1'
export AWS_ACCESS_KEY_ID='AKIAUFLB1TELK2XPFLL3'
export AWS_SECRET_ACCESS_KEY='OliVvgOlqpvbGa/uoxe946bFu6c2MjyZpJfU15kh'
unset AWS_SESSION_TOKEN
```

### 2. Verify identity
```bash
aws sts get-caller-identity --endpoint-url "$AWS_ENDPOINT_URL"
```
```
{
    "UserId": "AIDAISPSDM0GGTOSGAIV",
    "Account": "491827305948",
    "Arn": "arn:aws:iam::491827305948:user/stonepass-investigator"
}
```

### 3. Retrieve CloudTrail events
```bash
aws cloudtrail lookup-events --endpoint-url "$AWS_ENDPOINT_URL" \
  --max-results 50 --output json
```

### 4. Analyze the event timeline

The events reveal three distinct phases:

#### Phase 0 — Prior legitimate activity
Older events (eventVersion 1.11) show `stonepass-warden` from internal IP `10.30.41.118` performing routine reconnaissance across IAM, CloudTrail, and S3.

#### Phase 1 — Setup by Root (127.0.0.1)
Root from `127.0.0.1` creates the trail, user, policy, and access keys (likely an automated setup for the CTF environment):
- `StopLogging` / `DeleteTrail` (InternalFailure)
- `CreateTrail` → `StartLogging`
- `CreateUser` → `PutUserPolicy` → `CreateAccessKey`

#### Phase 2 — Compromised user from internal IP (10.30.41.118)
`stonepass-warden` continues reconnaissance from `10.30.41.118`:
- DescribeTrails, GetTrailStatus, GetEventSelectors
- ListBucket, ListObjectsV2 on `stonepass-audit-trail-logs`
- ListUsers, GetUser, ListAccessKeys

**Last action from 10.30.41.118:** `ListAccessKeys` at `2026-07-28T07:13:16Z`

#### Phase 3 — Attacker takeover from 192.0.2.55
The same IAM user `stonepass-warden` suddenly appears from external IP `192.0.2.55` with a different user-agent (different Python/Boto3/kernel versions):

| Time (UTC) | Action | Result |
|---|---|---|
| 07:13:37 | `GetTrailStatus` | **First action from attacker** |
| 07:13:40 | `DeleteTrail` | **AccessDeniedException** |
| 07:13:41 | `ListBucket` (stonepass-audit-trail-logs) | Success — bucket enumerated |
| 07:13:43 | `ListObjectsV2` | Success |
| 07:13:45 | `GetObject` (audit.log.gz) | NoSuchKey |
| 07:13:47 | **`StopLogging`** | **Success — trail disabled** |

## Answers

| # | Question | Answer |
|---|---|---|
| Q1 | Last CloudTrail API action from internal IP before attacker session | `ListAccessKeys` |
| Q2 | First CloudTrail API action from attacker IP | `GetTrailStatus` |
| Q3 | API action explicitly denied before trail stopped | `DeleteTrail` |
| Q4 | S3 bucket enumerated before stopping the trail | `stonepass-audit-trail-logs` |
| Q5 | Name of the CloudTrail trail that was stopped | `stonepass-audit-trail` |
| Q6 | IAM username whose credentials were used to disable the trail | `stonepass-warden` |
| Q7 | IP address that disabled the trail | `192.0.2.55` |
| Q8 | API action used to disable the audit trail | `StopLogging` |

## Key Evidence

- **IP transition:** The attacker IP `192.0.2.55` differs from the legitimate internal IP `10.30.41.118`
- **User-Agent change:** From `Boto3/1.34.0` on `Python/3.11.9` (EC2) to `Boto3/1.29.7` on `Python/3.10.12` (external)
- **Denied action:** `DeleteTrail` returned `AccessDeniedException`, forcing the attacker to use `StopLogging` instead
- **Bucket enumeration:** `ListBucket` and `ListObjectsV2` on `stonepass-audit-trail-logs` preceded the trail disable
- **Trail stopped:** `StopLogging` on `stonepass-audit-trail` succeeded from `192.0.2.55` using `stonepass-warden` credentials

## Reproduce
```bash
python3 "HTB_CTF/Claude/Wrong Stamp/solve.py"
```

## Flag
The flag is submitted through the CTF portal by answering the 8 investigation questions correctly. Each answer is validated against the CloudTrail event data.
