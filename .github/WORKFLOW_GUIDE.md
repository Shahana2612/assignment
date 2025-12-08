# GitHub Actions Workflows

This repository uses GitHub Actions for automated Terraform deployments.

## Workflow: Infrastructure Deployment

### File: `.github/workflows/infrastructure.yml`

This is a **shared workflow** that supports both **manual and automatic** triggers.

---

## **How to Use**

### **1. Manual Trigger (On-Demand)**

#### Plan Only:
1. Go to GitHub → **Actions** tab
2. Select **"Deploy Infrastructure"** workflow
3. Click **"Run workflow"**
4. Leave `terraform_action` as **`plan`**
5. Click **"Run workflow"**

The workflow will run `terraform plan` and show what changes would be made.

#### Apply Changes:
1. Go to GitHub → **Actions** tab
2. Select **"Deploy Infrastructure"** workflow
3. Click **"Run workflow"**
4. Change `terraform_action` to **`apply`**
5. Click **"Run workflow"**

The workflow will run `terraform plan` followed by `terraform apply` to deploy infrastructure.

#### Destroy Infrastructure:
1. Go to GitHub → **Actions** tab
2. Select **"Deploy Infrastructure"** workflow
3. Click **"Run workflow"**
4. Change `terraform_action` to **`destroy`**
5. Click **"Run workflow"**

⚠️ **Warning**: This will destroy all infrastructure!

---

### **2. Automatic Trigger (On Code Push)**

When you push changes to the **`dev`** branch (specifically changes in the `terraform/` folder):

1. Workflow automatically starts
2. Runs `terraform plan` first
3. If plan succeeds, automatically runs `terraform apply`
4. Infrastructure is deployed without manual intervention

**Trigger conditions:**
- Branch: `dev`
- Modified paths: `terraform/**`

---

## **How the Workflow Works**

```
Manual Trigger or Push to dev
         ↓
   Terraform Plan
         ↓
  Upload Plan Artifact
         ↓
  Manual trigger with 'plan'? → Show results only
         ↓
  Manual trigger with 'apply'? OR Automatic push? → Terraform Apply
         ↓
  Display Outputs
         ↓
  ✅ Complete
```

---

## **Required Setup**

### **1. AWS Credentials (Secrets)**

Add these as GitHub Secrets to your repository:

1. Go to Repository Settings → **Secrets and variables** → **Actions**
2. Create these secrets:
   - `AWS_ACCESS_KEY_ID` - Your AWS access key
   - `AWS_SECRET_ACCESS_KEY` - Your AWS secret key

### **2. Environment Variables**

The workflow uses:
- **Region**: `us-west-2`
- **Environment**: `dev`
- **Terraform Version**: `1.5.0`

---

## **Workflow Jobs**

# GitHub Actions Workflows

This repository uses GitHub Actions for automated Terraform deployments.

## Workflow: Infrastructure Deployment

### File: `.github/workflows/infrastructure.yml`

This is a **shared workflow** that supports both **manual and automatic** triggers.

---

## **How to Use**

### **1. Manual Trigger (On-Demand)**

#### Plan Only:
1. Go to GitHub → **Actions** tab
2. Select **"Deploy Infrastructure"** workflow
3. Click **"Run workflow"**
4. Leave `terraform_action` as **`plan`**
5. Click **"Run workflow"**

The workflow will run `terraform plan` and show what changes would be made.

#### Apply Changes:
1. Go to GitHub → **Actions** tab
2. Select **"Deploy Infrastructure"** workflow
3. Click **"Run workflow"**
4. Change `terraform_action` to **`apply`**
5. Click **"Run workflow"**

The workflow will run `terraform plan` followed by `terraform apply` to deploy infrastructure.

#### Destroy Infrastructure:
1. Go to GitHub → **Actions** tab
2. Select **"Deploy Infrastructure"** workflow
3. Click **"Run workflow"**
4. Change `terraform_action` to **`destroy`**
5. Click **"Run workflow"**

⚠️ **Warning**: This will destroy all infrastructure!

---

### **2. Automatic Trigger (On Code Push)**

When you push changes to the **`dev`** branch (specifically changes in the `terraform/` folder):

1. Workflow automatically starts
2. Runs `terraform plan` first
3. If plan succeeds, automatically runs `terraform apply`
4. Infrastructure is deployed without manual intervention

**Trigger conditions:**
- Branch: `dev`
- Modified paths: `terraform/**`

---

## **How the Workflow Works**

```
Manual Trigger or Push to dev
         ↓
   Terraform Plan
         ↓
  Upload Plan Artifact
         ↓
  Manual trigger with 'plan'? → Show results only
         ↓
  Manual trigger with 'apply'? OR Automatic push? → Terraform Apply
         ↓
  Display Outputs
         ↓
  ✅ Complete
```

---

## **Required Setup**

### **1. AWS Credentials (Secrets)**

Add these as GitHub Secrets to your repository:

1. Go to Repository Settings → **Secrets and variables** → **Actions**
2. Create these secrets:
   - `AWS_ACCESS_KEY_ID` - Your AWS access key
   - `AWS_SECRET_ACCESS_KEY` - Your AWS secret key

### **2. Environment Variables**

The workflow uses:
- **Region**: `us-west-2`
- **Environment**: `dev`
- **Terraform Version**: `1.5.0`

---

## **Workflow Jobs**

### **Plan Job** (Always runs)
- Checkout code
- Setup Terraform
- Configure AWS credentials
- Init, validate, and plan
- Upload plan artifact

### **Apply Job** (Conditional)
- Runs if:
  - Manual trigger with `apply` action, OR
  - Automatic push to `dev` branch
- Downloads plan artifact
- Applies changes
- Displays outputs

### **Destroy Job** (Conditional)
- Runs if:
  - Manual trigger with `destroy` action
- Destroys all infrastructure

---

## **Viewing Workflow Results**

1. Go to **Actions** tab
2. Click on the workflow run
3. View logs and status
4. Download artifacts if needed

---

## **Best Practices**

✅ **DO:**
- Review the plan before applying
- Use manual trigger for important changes
- Keep AWS credentials secure
- Monitor workflow runs

❌ **DON'T:**
- Commit AWS credentials to the repo
- Use production credentials in dev environment
- Destroy infrastructure without backup
- Modify workflows without testing

---

## **Troubleshooting**

### Workflow fails with "AWS credentials not found"
- Verify `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY` are set in Secrets

### Plan shows no changes
- This is normal if no Terraform files changed

### Apply fails
- Check the logs for error details
- Verify AWS account has required permissions
- Check S3 bucket naming (must be globally unique)

---

## **Architecture**

The deployment creates:
- 1 VPC with 2 public and 2 private subnets
- 1 Application Load Balancer
- 1 EC2 instance (running Apache web server)
- 1 S3 bucket
- 1 S3 VPC Gateway Endpoint
- IAM roles and policies for EC2 → S3 access

Total resources: ~31

---

## **Costs**

⚠️ **This deployment may incur AWS charges:**
- ALB: ~$16/month
- EC2 (t3.micro): ~$8/month
- Data transfer: variable
- Other services: minimal

**Tip**: Use `destroy` action to remove resources when not needed!

## Setup (Detailed)

This section merges the detailed setup steps for GitHub Actions and backend resources.

### Step 1: Add AWS Credentials to GitHub Secrets

#### Via GitHub Web UI:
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

#### Via GitHub CLI:
```bash
gh secret set AWS_ACCESS_KEY_ID --body "your-access-key-id"
gh secret set AWS_SECRET_ACCESS_KEY --body "your-secret-access-key"
```

---

### Step 2: Verify Workflow File

Workflow file location: `.github/workflows/infrastructure.yml`

The workflow includes:
- ✓ Plan job (always runs)
- ✓ Apply job (conditional)
- ✓ Destroy job (conditional)

---

### Step 3: Test the Workflow

#### Test 1: Manual Plan
1. Go to **Actions** tab
2. Select **Deploy Infrastructure**
3. Click **Run workflow**
4. Leave `terraform_action` as `plan`
5. Click **Run workflow**
6. Wait for completion

#### Test 2: Manual Apply
1. Go to **Actions** tab
2. Select **Deploy Infrastructure**
3. Click **Run workflow**
4. Change `terraform_action` to `apply`
5. Click **Run workflow**
6. Wait for deployment

#### Test 3: Automatic Trigger
1. Make a change to any file in `terraform/` folder
2. Commit and push to `dev` branch
3. Workflow automatically starts
4. Watch as it plans and applies automatically

---

### Workflow Triggers Explained (Reference)

Manual Trigger (workflow_dispatch) and Automatic Trigger (push to `dev`) are configured in the workflow file. Use manual runs to preview changes and automatic for CI/CD flows.

---

### Monitoring & Artifacts

- View logs in Actions tab
- Download plan artifacts from the workflow run (artifact name: `tfplan-<run-id>`)

---

### Backend resources (S3 + DynamoDB)

If you use the S3 backend configured in `terraform/provider.tf`, create these resources first (run locally using AWS CLI):

```bash
# Create S3 bucket (replace name if already taken)
aws s3api create-bucket --bucket terraform-state-bucket-dev01 --region us-west-2 --create-bucket-configuration LocationConstraint=us-west-2

# Enable encryption (SSE-S3)
aws s3api put-bucket-encryption --bucket terraform-state-bucket-dev01 --server-side-encryption-configuration '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}' --region us-west-2

# Enable versioning (recommended)
aws s3api put-bucket-versioning --bucket terraform-state-bucket-dev01 --versioning-configuration Status=Enabled --region us-west-2

# Create DynamoDB table for locks (on-demand billing)
aws dynamodb create-table \
  --table-name my-terraform-lock-table \
  --attribute-definitions AttributeName=LockID,AttributeType=S \
  --key-schema AttributeName=LockID,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST \
  --region us-west-2
```

If the bucket name collides, choose a unique name (e.g., `terraform-state-<your-username>-dev`) and update `provider.tf` accordingly.

---

### Quick Local Validation (optional)

If you prefer to validate locally without backend access, temporarily comment out the `backend "s3" { ... }` block in `terraform/provider.tf` and run:

```bash
cd terraform
terraform fmt -recursive
terraform init
terraform validate
terraform plan -var-file=environments/dev.tfvars
```

Remember to re-enable the backend block when ready to use remote state.

---

### Troubleshooting (common reasons for `terraform init` failures)

- **Access Denied**: Check GitHub Secrets and IAM permissions
- **Backend not found**: Create the S3 bucket and DynamoDB table, or switch to local backend temporarily
- **S3 bucket name collision**: Choose a globally unique bucket name

---

### Next Steps

1. Add AWS secrets to GitHub (names must be `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY`).
2. Create backend resources if you will use remote state.
3. Run a manual `plan` in Actions to verify.

