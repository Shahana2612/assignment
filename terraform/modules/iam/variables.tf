variable "ec2_iam_role_name" {
  description = "Name of the IAM role for EC2 to access S3"
  type        = string
}

variable "s3_bucket_name" {
  description = "Name of the S3 bucket for IAM policy"
  type        = string
}