module "networking" {
  source = "./modules/networking"

  name_prefix         = local.name_prefix
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  allowed_ssh_cidr    = var.allowed_ssh_cidr
}

module "compute" {
  source = "./modules/compute"

  name_prefix       = local.name_prefix
  project_name      = var.project_name
  environment       = var.environment
  aws_region        = var.aws_region
  subnet_id         = module.networking.public_subnet_ids[0]
  security_group_id = module.networking.security_group_id
  instance_type     = var.instance_type
  ami_id            = var.ami_id
  s3_bucket_name    = aws_s3_bucket.app_assets.id
  s3_bucket_arn     = aws_s3_bucket.app_assets.arn

  # Ensures IGW and public route table associations exist before EC2 User Data runs
  depends_on = [module.networking]
}