resource "aws_db_subnet_group" "rds" {
  name = "${var.project_name}-rds-subnet-group"
  subnet_ids = var.private_subnet_ids
  description = "Subnet group for ${var.db_config.engine}"

  tags = {
    Name = "${var.project_name}-rds-subnet-group"
  }
}

resource "random_password" "db_master" {
  length = 16
  special = false
}

resource "aws_ssm_parameter" "db_password" {
  name = "/${var.project_name}/rds/password"
  description = "Master password for RDS instance"
  type = "SecureString"
  value = random_password.db_master.result

  tags = {
    Name = "${var.project_name}-db-password"
  }
}

resource "aws_db_instance" "database" {
  identifier = "${var.project_name}-db"

  engine = var.db_config.engine
  engine_version = var.db_config.engine_version
  instance_class = var.db_config.instance_class
  allocated_storage = var.db_config.allocated_storage
  storage_type = var.db_config.storage_type

  db_name = var.db_name
  username = var.db_username
  password = random_password.db_master.result
  # aws ssm get-parameter --name "/project_name/rds/password" --with-decryption --query "Parameter.Value" --output text
  db_subnet_group_name = aws_db_subnet_group.rds.name
  vpc_security_group_ids = [var.rds_sg_id]
  publicly_accessible = false

  backup_retention_period = 0
  skip_final_snapshot = var.db_config.skip_final_snapshot
  deletion_protection = var.db_config.deletion_protection

  tags = {
    Name = "${var.project_name}-db"
  }
}
