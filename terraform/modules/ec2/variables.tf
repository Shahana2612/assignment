variable "vpc_id" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "alb_sg_id" {
  type = string
}

variable "tags" {
  description = "A map of tgas to assign to the resources"
  type        = map(string)
  default     = {}
}


variable "aws_ec2_security_group_name" {
  description = "Name of the EC2 security group name"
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

variable "iam_instance_profile" {
  description = "IAM instance profile name for EC2"
  type        = string
}

variable "environment" {
  description = "Deployment environment (e.g., dev, prod)"
  type        = string
}