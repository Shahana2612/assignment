region         = "us-west-2"

vpc_cidr                    = "10.0.0.0/16"
subnet_cidr_block_public    = ["10.0.0.0/24", "10.0.1.0/24"]
subnet_cider_block_private  = ["10.0.10.0/24", "10.0.11.0/24"]

key_name                     = "dev-assignment"
aws_ec2_security_group_name = "dev-ec2-sg"
instance_type               = "t3.micro"
ec2_iam_role_name           = "dev-ec2-s3-role"

alb_name                    = "dev-assignment-alb"
alb_sg_name                 = "dev-alb-sg"
target_group_name           = "dev-app-tg"
environment                 = "dev"

s3_bucket_name              = "dev-assignment-bucket01"

tags = {
  Environment = "dev"
  Project     = "dev-assignment"
  User        = "shahana"
}