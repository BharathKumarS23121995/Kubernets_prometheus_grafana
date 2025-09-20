module "vpc" {
  source       = "./modules/vpc"
  subnet_name  = var.subnet_name
  cidr_block   = var.subnet_cidr
  vpc_cidr     = var.vpc_cidr
  igw_name     = var.igw_name
  rt_name      = var.rt_name
  vpc_name     = var.vpc_name
  subnet_cidr  = var.subnet_cidr
}

module "sg" {
  source         = "./modules/security_group"
  vpc_id         = module.vpc.this_vpc_id
  sg_name        = var.sg_name
  sg_description = var.sg_description
  tags           = var.tags
}

module "ec2" {
  source        = "./modules/ec2"
  ami           = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name
  subnet_id     = module.vpc.this_subnet_id
  sg_ids        = [module.sg.this_sg_id]
  tags          = var.tags
  user_data_script =  file(var.user_data_script)  # Separate script for EC2 bootstrapping
}
