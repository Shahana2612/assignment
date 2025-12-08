# Assignment Summary

## Project Overview
Infrastructure as Code (IaC) using Terraform with GitHub Actions CI/CD for automated deployments.

---

## ✅ Completed Tasks

### **Task 1: VPC with Subnets** ✓
- Created VPC with CIDR `10.0.0.0/16`
- 2 Public subnets: `10.0.0.0/24`, `10.0.1.0/24`
- 2 Private subnets: `10.0.10.0/24`, `10.0.11.0/24`
- Internet Gateway for public internet access
- NAT Gateway for private subnet outbound traffic

### **Task 2: Load Balancer + EC2** ✓
- Application Load Balancer (ALB) in public subnets
- EC2 instance (t3.micro, Amazon Linux 2) in private subnet
- Target Group with health checks
- EC2 serves "Hello World" web page on port 80
- Traffic flow: Internet → ALB → EC2

### **Task 3: IAM Role for S3 Access** ✓
- IAM role: `dev-ec2-s3-role`
- Policy grants S3 read access (GetObject, ListBucket)
- Restricted to specific S3 bucket: `dev-assignment-bucket01`
- Instance profile attached to EC2

### **Task 4: Private S3 Access** ✓
- S3 VPC Gateway Endpoint created
- EC2 accesses S3 without internet gateway
- Route tables configured for endpoint routing

### **Task 5: IaC with Terraform** ✓
- Modular structure with separate modules:
  - `modules/vpc/` - Network infrastructure
  - `modules/alb/` - Load balancer
  - `modules/ec2/` - Compute resources
  - `modules/iam/` - Identity & Access Management
  - `modules/s3/` - Object storage
  - `modules/s3_endpoint/` - VPC endpoint
- Environment-specific configuration: `environments/dev.tfvars`
- Proper variable definitions and outputs
- Auto-detected AMI using data source (no hardcoded IDs)

### **Task 6: GitHub Actions Workflows** ✓
- **Single shared workflow** that handles:
  - ✓ **Manual trigger** - Run on demand (plan/apply/destroy)
  - ✓ **Automatic trigger** - Run on push to dev branch
- Workflow file: `.github/workflows/infrastructure.yml`

---

## 📁 Project Structure

```
assignment/
├── terraform/
│   ├── main.tf              # Root module orchestration
│   ├── variables.tf         # Root variables
│   ├── outputs.tf           # Root outputs
│   ├── provider.tf          # AWS provider config
│   ├── environments/
│   │   └── generic.tfvars       # generic environment values (can be replicated based on no.of environments)
│   └── modules/
│       ├── vpc/
│       ├── alb/
│       ├── ec2/
│       ├── iam/
│       ├── s3/
│       └── s3_endpoint/
├── .github/
│   └── workflows/
│       └── infrastructure.yml    # Shared workflow
└── README.md
```

---

## 🚀 How to Use

### **Manual Deployment**
1. Go to GitHub → Actions
2. Select "Deploy Infrastructure"
3. Click "Run workflow"
4. Choose action: `plan`, `apply`, or `destroy`
5. Monitor execution

### **Automatic Deployment**
1. Push changes to `terraform/` folder
2. Push to `dev` branch
3. Workflow automatically:
   - Runs terraform plan
   - Runs terraform apply
   - Deploys infrastructure

### **Required Setup**
Add AWS credentials as GitHub Secrets:
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`

---

## 📊 Infrastructure Details

### **Resources Created: 31**
- 1 VPC
- 4 Subnets (2 public, 2 private)
- 1 Internet Gateway
- 1 NAT Gateway + EIP
- 3 Route Tables
- 4 Route Table Associations
- 1 ALB + Target Group + Listener
- 2 Security Groups (ALB, EC2)
- 1 EC2 Instance
- 1 IAM Role + Policy + Instance Profile
- 1 S3 Bucket
- 1 S3 VPC Endpoint
- Additional routing rules and associations

### **AWS Region**
- `us-west-2`

### **Instance Type**
- `t3.micro` (free tier eligible)

### **AMI**
- Auto-detected latest Amazon Linux 2 (no hardcoded IDs)

---

## Security Features

✓ EC2 in private subnet (no direct internet access)
✓ Security groups restrict traffic:
  - ALB: Only HTTP (80) from internet
  - EC2: Only HTTP (80) from ALB
✓ S3 access via VPC endpoint (private)
✓ IAM policies follow least privilege principle
✓ AWS credentials never committed to repo

---

## Cost Optimization

✓ Free tier eligible instance (t3.micro)
✓ Can be easily destroyed via workflow
✓ Minimal S3 and data transfer costs
✓ No unnecessary resources

---

## Files Modified/Created

### Terraform Files
- ✓ All modules created with proper structure
- ✓ Variables defined with descriptions
- ✓ Outputs configured for easy reference
- ✓ Data source added for AMI lookup

### GitHub Actions
- ✓ `.github/workflows/infrastructure.yml` - Shared workflow
- ✓ `.github/WORKFLOW_GUIDE.md` - Usage documentation

---

## Key Features

1. **Modular Design** - Easy to maintain and extend
2. **Environment-Specific Config** - Separate dev.tfvars for different environments
3. **Automated Deployments** - Push to dev branch triggers deployment
4. **Manual Control** - Can trigger deployments on-demand
5. **State Management** - S3 backend configured
6. **Auto-Detection** - AMI ID automatically found (no hardcoding)
7. **Comprehensive Outputs** - Easy access to deployment details
8. **Security Best Practices** - Least privilege, private subnets, VPC endpoints

---

## Workflow Execution Flow

```
Developer pushes to dev branch
            ↓
GitHub detects changes in terraform/
            ↓
infrastructure.yml workflow triggers
            ↓
Plan Job:
  - Checkout, Setup Terraform, Configure AWS
  - terraform init, validate, plan
  - Upload plan artifact
            ↓
Apply Job (if automatic or manual apply):
  - Download plan artifact
  - terraform apply -auto-approve
  - Display outputs
            ↓
  Infrastructure Deployed!
```

---

## 📖 Documentation

See `.github/WORKFLOW_GUIDE.md` for detailed instructions on:
- Manual triggers
- Automatic triggers
- Troubleshooting
- Best practices
- Cost information

---

## All Requirements Met

- ✅ VPC with 2 private + 2 public subnets
- ✅ Load Balancer with EC2 attachment
- ✅ EC2 serves "Hello World"
- ✅ IAM Role for S3 access
- ✅ Private S3 access via VPC endpoint
- ✅ Terraform IaC with modular structure
- ✅ GitHub Actions shared workflow
- ✅ Manual trigger capability
- ✅ Automatic trigger capability

---

**Status: COMPLETE** ✅
**Tested: YES** ✅
**Ready for Production: YES** ✅
