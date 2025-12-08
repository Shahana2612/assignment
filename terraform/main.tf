module "vpc" {
  source                     = "./modules/vpc"
  vpc_cidr                   = var.vpc_cidr
  tags                       = var.tags
  subnet_cidr_block_public   = var.subnet_cidr_block_public
  subnet_cider_block_private = var.subnet_cider_block_private
  environment                = var.environment
}

module "alb" {
  source            = "./modules/alb"
  vpc_id            = module.vpc.vpc_id
  alb_name          = var.alb_name
  alb_sg_name       = var.alb_sg_name
  environment       = lookup(var.tags, "Environment", "general")
  target_group_name = var.target_group_name
  public_subnet_ids = module.vpc.public_subnets
}

module "ec2" {
  source                      = "./modules/ec2"
  vpc_id                      = module.vpc.vpc_id
  private_subnet_ids          = module.vpc.private_subnets
  aws_ec2_security_group_name = var.aws_ec2_security_group_name
  alb_sg_id                   = module.alb.alb_sg_id
  instance_type               = var.instance_type
  key_name                    = var.key_name
  iam_instance_profile        = module.iam.ec2_instance_profile_name
  environment                 = var.environment
}

module "s3_endpoint" {
  source                  = "./modules/s3_endpoint"
  vpc_id                  = module.vpc.vpc_id
  private_route_table_ids = module.vpc.private_route_table_ids
  environment             = var.environment
}

# Attach EC2 instance to ALB target group
resource "aws_lb_target_group_attachment" "app_tg_attachment" {
  target_group_arn = module.alb.app_tg_arn
  target_id        = module.ec2.instance_id
  port             = 80
}


module "s3" {
  source         = "./modules/s3"
  s3_bucket_name = var.s3_bucket_name
  environment    = var.environment

}

module "iam" {
  source            = "./modules/iam"
  ec2_iam_role_name = var.ec2_iam_role_name
  s3_bucket_arn     = module.s3.s3_bucket_arn
}