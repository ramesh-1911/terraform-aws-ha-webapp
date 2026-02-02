module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr = "10.0.0.0/16"

  public_subnets = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]

  private_subnets = [
    "10.0.11.0/24",
    "10.0.12.0/24"
  ]

  environment = "dev"
}

module "security_groups" {
  source = "../../modules/security-group"

  vpc_id     = module.vpc.vpc_id
  my_ip      = "122.164.85.76"
  environment = "dev"
}

module "alb" {
  source = "../../modules/alb"

  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnet_ids
  alb_sg_id      = module.security_groups.alb_sg_id
  environment    = "dev"
}

module "asg" {
  source = "../../modules/asg"

  private_subnets   = module.vpc.private_subnet_ids
  app_sg_id         = module.security_groups.app_sg_id
  target_group_arn = module.alb.target_group_arn
  environment       = "dev"
}

module "bastion" {
  source = "../../modules/bastion"

  public_subnet_id = module.vpc.public_subnet_ids[0]
  bastion_sg_id    = module.security_groups.bastion_sg_id
  environment      = "dev"
  key_name         = "terraform-key"
}

module "rds" {
  source = "../../modules/rds"

  private_subnets = module.vpc.private_subnet_ids
  rds_sg_id       = module.security_groups.rds_sg_id
  environment     = "dev"

  db_username = "admin"
  db_password = "StrongPass123!"
}
