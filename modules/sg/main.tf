resource "aws_security_group" "bastion" {
  name = "${var.project_name}-bastion-sg"
  description = "Bastion host security group"
  vpc_id = var.vpc_id

  tags = {
    Name = "${var.project_name}-bastion-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "bastion_ssh" {
  security_group_id = aws_security_group.bastion.id
  cidr_ipv4 = var.allowed_ssh_cidr
  from_port = 22
  ip_protocol = "tcp"
  to_port = 22
}

resource "aws_vpc_security_group_egress_rule" "bastion_all_out" {
  security_group_id = aws_security_group.bastion.id
  cidr_ipv4 = "0.0.0.0/0"
  ip_protocol = "-1"
}

resource "aws_security_group" "app" {
  name = "${var.project_name}-app-sg"
  vpc_id = var.vpc_id
  tags = {
    Name = "${var.project_name}-app-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "app_ssh_from_bastion" {
  security_group_id = aws_security_group.app.id
  referenced_security_group_id = aws_security_group.bastion.id
  from_port = 22
  ip_protocol = "tcp"
  to_port = 22
}

resource "aws_security_group" "rds" {
  name = "${var.project_name}-rds-sg"
  description = "RDS Security group"
  vpc_id = var.vpc_id

  tags = {
    Name = "${var.project_name}-rds-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "rds_postgres" {
  security_group_id = aws_security_group.rds.id
  referenced_security_group_id = aws_security_group.app.id
  from_port = 5432
  ip_protocol = "tcp"
  to_port = 5432
}
