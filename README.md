# assignment

AWS Terraform assignment — creates a VPC, ALB, private EC2, S3, IAM and a VPC S3 endpoint.

Quick links:

- Assignment summary: `ASSIGNMENT_SUMMARY.md`
- Workflow & CI guide: `.github/WORKFLOW_GUIDE.md`
- Terraform code: `terraform/`

Quick start

1. Add GitHub Secrets: `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY` (Repository → Settings → Secrets)
2. Ensure S3 backend & DynamoDB lock table exist (or temporarily use local state)
3. Push to `main` branch or run the workflow manually from Actions (choose `plan` first)

See `.github/WORKFLOW_GUIDE.md` for full details.
