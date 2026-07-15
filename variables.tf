variable "aws_region" {
  type = string
  description = "region for test task deployement"
}

variable "aws_key_name" {
  type = string
  description = "SSH key name"
}

variable "project_name" {
  type = string
  description = "Project name from vpc module"
}

variable "vpc_cidr" {
  type = string
  description = "CIDR for main VPC from vpc module"
}

variable "enable_dns_hostnames" {
  type = bool
  default = true
  description = "public instances auto DNS naming"
}

variable "enable_dns_support" {
  type = bool
  default = true
  description = "DNS-server enabling inside VPC"
}

variable "public_subnets_cidrs" {
  type = map(object({
    cidr_block = string
    az_index = number
  }))
  description = "public subnets CIDRs and zones list"
}

variable "private_subnets_cidrs" {
  type = map(object({
    cidr_block = string
    az_index = number
  }))
  description = "private subnets CIDRs and zones list"
}

variable "db_username" {
  type = string
  sensitive = true
}
