variable "vpc_id" {
  type = string
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "alb_sg_name" {
  description = "Name of the ALB Security group name"
  type        = string
}

variable "alb_name" {
  description = "Name of the ALB name"
  type        = string
}

variable "environment" {
  type = string
}

variable "target_group_name" {
  description = "Name fo the ALB target group name"
  type        = string
}