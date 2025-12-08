variable "region" {
  description = "AWS region"
  type        = string
}

## VPC ##

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "tags" {
  description = "A map of tags to assign to the resources"
  type        = map(string)
  default     = {}
}

variable "subnet_cidr_block_public" {
  description = "CIDR blocks for the public subnets"
  type        = list(string)
}

variable "subnet_cider_block_private" {
  description = "CIDR blocks for the private subnets"
  type        = list(string)
}


## EC2 ##

variable "aws_ec2_security_group_name" {
  description = "Name of the EC2 security group"
  type        = string
}

variable "sg_ingress_rules" {
  description = "List of ingress rules for the EC2 security group"
  type = list(object({
    from_port = number
    to_port   = number
    protocol  = string
  }))
  default = [
    {
      from_port = 80
      to_port   = 80
      protocol  = "tcp"
    }
  ]
}

variable "instance_type" {
  description = "Instance type value"
  type        = string
}

variable "key_name" {
  description = "Key pair name for EC2 instance"
  type        = string
}


## S3 Bucket ##

variable "s3_bucket_name" {
  description = "S3 bucket name for testing EC2 access"
  type        = string
}


## IAM ##

variable "ec2_iam_role_name" {
  description = "Name of the IAM role for EC2 to access S3"
  type        = string
}


## ALB ##

variable "alb_name" {
  description = "Name of the ALB"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "target_group_name" {
  description = "Name of the ALB target group"
  type        = string
}

variable "alb_sg_name" {
  description = "Name of the ALB security group"
  type        = string
}
