# S3 bucket (for testing access) - optional but nice
resource "aws_s3_bucket" "app_bucket" {
  bucket = var.s3_bucket_name

  tags = {
    Name = "assignment-s3-bucket"
  }
}