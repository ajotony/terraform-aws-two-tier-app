module "vpc" {
  source = "./modules/vpc"

  project_name = var.project_name
  vpc_cidr     = var.vpc_cidr
}

module "networking" {
  source = "./modules/networking"

  project_name        = var.project_name
  vpc_id              = module.vpc.vpc_id
  internet_gateway_id = module.vpc.internet_gateway_id

  public_subnet_1_cidr = var.public_subnet_1_cidr
  public_subnet_2_cidr = var.public_subnet_2_cidr

  private_subnet_1_cidr = var.private_subnet_1_cidr
  private_subnet_2_cidr = var.private_subnet_2_cidr

  availability_zone_1 = var.availability_zone_1
  availability_zone_2 = var.availability_zone_2
}

module "security_group" {
  source = "./modules/security-group"

  project_name = var.project_name
  vpc_id       = module.vpc.vpc_id
  my_ip        = var.my_ip
}

module "compute" {
  source = "./modules/compute"

  project_name  = var.project_name
  instance_type = var.instance_type
  key_name      = var.key_name

  subnet_id = module.networking.public_subnet_1_id

  security_group_id = module.security_group.ec2_security_group_id
}

module "database" {
  source = "./modules/database"

  project_name = var.project_name

  subnet_1_id = module.networking.private_subnet_1_id
  subnet_2_id = module.networking.private_subnet_2_id

  security_group_id = module.security_group.rds_security_group_id

  allocated_storage = var.db_allocated_storage
  instance_class    = var.db_instance_class

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password
}