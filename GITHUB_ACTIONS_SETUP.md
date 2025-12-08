# GitHub Actions Setup Guide

## Step 1: Add AWS Credentials to GitHub Secrets

### Via GitHub Web UI:
1. Go to your repository on GitHub
2. Click **Settings** → **Secrets and variables** → **Actions**
3. Click **New repository secret**
4. Add these two secrets:

**Secret 1:**
- Name: `AWS_ACCESS_KEY_ID`
- Value: Your AWS access key ID
- Click **Add secret**

**Secret 2:**
- Name: `AWS_SECRET_ACCESS_KEY`
- Value: Your AWS secret access key
- Click **Add secret**

### Via GitHub CLI:
```bash
gh secret set AWS_ACCESS_KEY_ID --body "your-access-key-id"
gh secret set AWS_SECRET_ACCESS_KEY --body "your-secret-access-key"
```

---

## Step 2: Verify Workflow File

Workflow file location: `.github/workflows/infrastructure.yml`

The workflow includes:
- ✓ Plan job (always runs)
- ✓ Apply job (conditional)
- ✓ Destroy job (conditional)

---

## Step 3: Test the Workflow

### Test 1: Manual Plan
1. Go to **Actions** tab
2. Select **Deploy Infrastructure**
3. Click **Run workflow**
4. Leave `terraform_action` as `plan`
5. Click **Run workflow**
6. Wait for completion

### Test 2: Manual Apply
1. Go to **Actions** tab
2. Select **Deploy Infrastructure**
3. Click **Run workflow**
4. Change `terraform_action` to `apply`
5. Click **Run workflow**
6. Wait for deployment

### Test 3: Automatic Trigger
1. Make a change to any file in `terraform/` folder
2. Commit and push to `dev` branch
3. Workflow automatically starts
4. Watch as it plans and applies automatically

---

## Workflow Triggers Explained

### **Manual Trigger (workflow_dispatch)**
```yaml
on:
  workflow_dispatch:
    inputs:
      terraform_action:
        description: 'Terraform action'
        required: true
        default: 'plan'
        type: choice
        options:
          - plan
          - apply
          - destroy
```

Allows you to run workflow on-demand from Actions tab with choice of action.

### **Automatic Trigger (push)**
```yaml
on:
  push:
    branches:
      - dev
    paths:
      - 'terraform/**'
```

Automatically triggers when you push to `dev` branch AND modify files in `terraform/` folder.

---

## Job Conditions

### **Plan Job**
- Always runs (both manual and automatic)
- Generates plan and uploads artifact

### **Apply Job**
```yaml
if: |
  (github.event_name == 'workflow_dispatch' && github.event.inputs.terraform_action == 'apply') ||
  (github.event_name == 'push' && github.ref == 'refs/heads/dev')
```

Runs if:
- Manual trigger with `apply` action, OR
- Automatic push to `dev` branch

### **Destroy Job**
```yaml
if: github.event_name == 'workflow_dispatch' && github.event.inputs.terraform_action == 'destroy'
```

Runs only for manual trigger with `destroy` action.

---

## Monitoring Workflow Execution

### View Logs:
1. Go to **Actions** tab
2. Click on workflow run
3. Click on job name (plan/apply/destroy)
4. View detailed logs

### Download Artifacts:
1. Click on workflow run
2. Scroll down to **Artifacts**
3. Download `tfplan-<run-id>`

### View Workflow Status:
- ✅ Green = Success
- ❌ Red = Failed
- ⏳ Yellow = Running

---

## Common Workflow Commands

### Deploy Everything (Plan + Apply)
```
Trigger: Manual with 'apply'
OR
Push to dev branch
```

### Just View Changes (Plan Only)
```
Trigger: Manual with 'plan'
```

### Cleanup (Destroy)
```
Trigger: Manual with 'destroy'
```

---

## Environment Variables Used

The workflow automatically:
- Sets region to `us-west-2`
- Uses `dev` environment
- Runs Terraform `1.5.0`
- Uses `dev.tfvars` for variables

---

## Error Troubleshooting

### ❌ "AWS credentials not found"
**Solution:** Check GitHub Secrets are set correctly
```bash
gh secret list
```

### ❌ "Terraform validation failed"
**Solution:** Check terraform files for syntax errors
```bash
cd terraform
terraform validate
```

### ❌ "Plan artifact not found"
**Solution:** Ensure plan job completed successfully
- Check plan job logs for errors
- Run plan job again

### ❌ "S3 bucket already exists"
**Solution:** S3 bucket names must be globally unique
- Change `s3_bucket_name` in `dev.tfvars`
- Push changes to trigger workflow again

---

## Best Practices

### ✅ DO:
- Review plan before applying
- Use manual 'plan' to check changes first
- Test in dev environment before production
- Keep AWS credentials secure
- Monitor workflow runs
- Use meaningful commit messages

### ❌ DON'T:
- Commit AWS credentials to repo
- Skip reviewing terraform plan
- Destroy production without backup
- Use weak AWS credentials
- Ignore workflow failures
- Manually modify infrastructure outside of Terraform

---

## Workflow File Location

```
.github/workflows/infrastructure.yml
```

This is the shared workflow that handles:
✅ Manual deployment (plan/apply/destroy)
✅ Automatic deployment (on push to dev)

---

## Next Steps

1. ✅ Add AWS Credentials to GitHub Secrets
2. ✅ Test Manual Plan workflow
3. ✅ Test Manual Apply workflow
4. ✅ Test Automatic workflow (push to dev)
5. ✅ Monitor and verify deployments
6. ✅ Run Destroy when done to save costs

---

## Support & Debugging

For issues, check:
1. Workflow logs in Actions tab
2. Terraform plan/apply output
3. AWS CloudTrail for API errors
4. GitHub Secrets configuration

Good luck! 🚀
