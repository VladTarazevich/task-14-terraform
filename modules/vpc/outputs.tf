output "vpc_id" {
  description = "The ID of the created VPC"
  value       = aws_vpc.main.id
}

output "vpc_cidr_block" {
  description = "The CIDR block of the VPC"
  value       = aws_vpc.main.cidr_block
}

output "public_subnets" {
  description = "Map of public subnets with details (id, cidr_block, availability_zone)"
  value = {
    for name, subnet in aws_subnet.public : name => {
      id                = subnet.id
      cidr_block        = subnet.cidr_block
      availability_zone = subnet.availability_zone
    }
  }
}

output "private_subnets" {
  description = "Map of private subnets with details (id, cidr_block, availability_zone)"
  value = {
    for name, subnet in aws_subnet.private : name => {
      id                = subnet.id
      cidr_block        = subnet.cidr_block
      availability_zone = subnet.availability_zone
    }
  }
}


output "public_subnet_ids" {
  description = "Map of public subnet IDs by name"
  value = {
    for name, subnet in aws_subnet.public : name => subnet.id
  }
}

output "private_subnet_ids" {
  description = "Map of private subnet IDs by name"
  value = {
    for name, subnet in aws_subnet.private : name => subnet.id
  }
}


output "nat_gateway_public_ip" {
  description = "Public IP address of the NAT Gateway"
  value       = aws_eip.nat.public_ip
}

output "nat_gateway_id" {
  description = "ID of the NAT Gateway"
  value       = aws_nat_gateway.nat.id
}
