variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "tags" {
  description = "A map of tgas to assign to the resources"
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

variable "environment" {
  type = string
}