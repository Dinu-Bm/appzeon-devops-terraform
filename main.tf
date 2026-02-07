module "vpc" {
  source = "./modules/vpc"
}

module "iam" {
  source = "./modules/iam"
}

module "alb" {
  source         = "./modules/alb"
  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
}

module "ec2" {
  source                  = "./modules/ec2"
  vpc_id                  = module.vpc.vpc_id
  private_subnet_id        = module.vpc.private_subnets[0]
  alb_sg_id               = module.alb.alb_sg_id
  instance_profile_name   = module.iam.instance_profile_name
  target_group_arn        = module.alb.target_group_arn
}