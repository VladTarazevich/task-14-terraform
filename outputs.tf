# VPC outputs
output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.vpc.vpc_id
}

output "vpc_cidr_block" {
  description = "The CIDR block of the VPC"
  value       = module.vpc.vpc_cidr_block
}

output "public_subnets" {
  description = "Map of public subnets with details"
  value       = module.vpc.public_subnets
}

output "private_subnets" {
  description = "Map of private subnets with details"
  value       = module.vpc.private_subnets
}

output "nat_public_ip" {
  description = "Public IP of the NAT Gateway"
  value       = module.vpc.nat_gateway_public_ip
}

# Security Groups outputs
output "bastion_sg_id" {
  description = "ID of the Bastion Security Group"
  value       = module.sg.bastion_sg_id
}

output "app_sg_id" {
  description = "ID of the Application Security Group"
  value       = module.sg.app_sg_id
}

output "rds_sg_id" {
  description = "ID of the RDS Security Group"
  value       = module.sg.rds_sg_id
}

# Bastion host output
output "bastion" {
  description = "Bastion host details (instance_id, public_ip, private_ip, ssh command)"
  value = {
    instance_id = module.bastion.instance_ids["bastion"]
    public_ip   = module.bastion.public_ips["bastion"]
    private_ip  = module.bastion.private_ips["bastion"]
    ssh_command = "ssh -i ${var.aws_key_name}.pem ubuntu@${module.bastion.public_ips["bastion"]}"
  }
}

# Application servers output
output "app_servers" {
  description = "Application servers details (instance_id, private_ip)"
  value = {
    for name, id in module.app_servers.instance_ids : name => {
      instance_id = id
      private_ip  = module.app_servers.private_ips[name]
    }
  }
}

# RDS output (sensitive)
output "rds" {
  description = "RDS instance details (endpoint, port, db_name, username, connection string)"
  value = {
    endpoint          = module.rds.endpoint
    port              = module.rds.port
    db_name           = module.rds.db_name
    username          = module.rds.username
    connection_string = "postgresql://${module.rds.username}@${module.rds.endpoint}:${module.rds.port}/${module.rds.db_name}"
  }
  sensitive = true
}
