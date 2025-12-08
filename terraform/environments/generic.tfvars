region = "us-west-2"

vpc_cidr                   = "10.0.0.0/16"
subnet_cidr_block_public   = ["10.0.0.0/24", "10.0.1.0/24"]
subnet_cider_block_private = ["10.0.10.0/24", "10.0.11.0/24"]

key_name                    = "general-assignment"
aws_ec2_security_group_name = "general-ec2-sg"
instance_type               = "t3.micro"
ec2_iam_role_name           = "general-ec2-s3-role"

alb_name          = "general-assignment-alb"
alb_sg_name       = "general-alb-sg"
target_group_name = "general-app-tg"

environment       = "general"

s3_bucket_name = "general-assignment-bucket01"

tags = {
  Environment = "general"
  Project     = "general-assignment"
  User        = "shahana"
}