terraform {
    required_version = ">= 1.5.0"
    required_providers {
        aws = {
        source  = "hashicorp/aws"
        version = "~> 5.0"
        }
    }

    backend "s3" {
        bucket         = "terraform-state-bucket-dev01"
        key            = "statefile/terraform.tfstate"
        region         = "us-west-2"
        dynamodb_table = "my-terraform-lock-table"
        encrypt        = true
    }
}


provider "aws" {
    region = "us-west-2"
} 