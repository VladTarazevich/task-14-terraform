variable "vpc_id" {
  type = string
  description = "VPC ID"
}

variable "project_name" {
  type = string
  description = "Project name"
}

variable "allowed_ssh_cidr" {
  type = string
  default = "0.0.0.0/0"
  description = "CIDR for SSH bastion connection"
}
