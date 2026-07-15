variable "vpc_cidr" {
  type = string
  description = "CIDR for main VPC"
}


variable "enable_dns_hostnames" {
  type        = bool
  default     = true
  description = "public instances auto DNS naming"
}

variable "enable_dns_support" {
  type        = bool
  default     = true
  description = "DNS-server enabling inside VPC"
}

variable "project_name" {
  type = string
  description = "Project name"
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

variable "public_route_destination_cidr_block" {
  type = string
  default = "0.0.0.0/0"
  description = "Destination"
}

variable "private_route_destination_cidr_block" {
  type = string
  default = "0.0.0.0/0"
  description = "Destination"
}
