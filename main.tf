data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

module "vpc" {
  source = "./modules/vpc"

  vpc_cidr = var.vpc_cidr
  project_name = var.project_name

  public_subnets_cidrs = var.public_subnets_cidrs
  private_subnets_cidrs = var.private_subnets_cidrs
}

module "sg" {
  source = "./modules/sg"

  vpc_id = module.vpc.vpc_id
  project_name = var.project_name
}

module "bastion" {
  source = "./modules/compute"
  project_name = var.project_name
  key_name = var.aws_key_name
  security_group_ids = [module.sg.bastion_sg_id]
  default_ami_id    = data.aws_ami.ubuntu.id

  instances = {
    "bastion" = {
      instance_type = "t3.micro"
      subnet_id = module.vpc.public_subnet_ids["public-a"]
      user_data = null
    }
  }
}

module "app_servers" {
  source = "./modules/compute"
  project_name = var.project_name
  key_name = var.aws_key_name
  security_group_ids = [module.sg.app_sg_id]
  default_ami_id    = data.aws_ami.ubuntu.id

  instances = {
    "app-server-1" = {
      instance_type = "t3.micro"
      subnet_id = module.vpc.private_subnet_ids["private-a"]
      user_data = "#!/bin/bash\nsudo apt-get update && sudo apt-get install -y nginx"
    }
  }
}

module "rds" {
  source = "./modules/rds"
  project_name = var.project_name
  rds_sg_id = module.sg.rds_sg_id
  
  private_subnet_ids = values(module.vpc.private_subnet_ids)

  db_name = "my_db" 
  db_username = var.db_username

  db_config = {
    engine = "postgres"
    engine_version = "13.23"
    instance_class = "db.t3.micro"
    allocated_storage = 20
  }
}
