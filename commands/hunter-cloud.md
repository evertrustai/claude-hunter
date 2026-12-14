---
name: hunter-cloud
description: Start cloud security assessment
---

# /hunter-cloud

Start a cloud security assessment for AWS, Azure, or GCP environments.

## Instructions

1. Ask the user for the cloud environment:
   - Provider: AWS, Azure, GCP, multi-cloud
   - Access level: external (bug bounty), authenticated, assumed role
   - Scope: specific services or broad assessment
2. Load provider-specific skills:
   - **AWS**: `cloud/aws-cloud-penetration-testing`, `cloud/aws-iam-privilege-escalation`, `cloud/aws-cognito-abuse`, `cloud/aws-metadata-ssrf-exploitation`, `cloud/aws-imdsv2-ssrf-bypass`, `cloud/auditing-aws-s3-bucket-permissions`
   - **Azure**: `cloud/azure-ad-illicit-consent-grant`, `cloud/azure-managed-identity-abuse`, `cloud/auditing-azure-active-directory-configuration`
   - **GCP**: `cloud/auditing-gcp-iam-permissions`
   - **Kubernetes**: `cloud/auditing-kubernetes-cluster-rbac`, `cloud/auditing-kubernetes-rbac-privilege-escalation`
3. Common cloud hunting paths:
   - S3 bucket misconfigurations → data exposure
   - SSRF → metadata endpoint → credential extraction
   - IAM misconfig → privilege escalation
   - Cognito misconfiguration → authentication bypass
   - Managed identity abuse → lateral movement
4. Document cloud-specific findings with region, service, and resource ARN/ID
