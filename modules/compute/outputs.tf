output "instance_ids" {
  description = "Map of EC2 instance IDs by name"
  value = {
    for name, inst in aws_instance.this : name => inst.id
  }
}

output "public_ips" {
  description = "Map of public IP addresses by name (may be null for instances without public IP)"
  value = {
    for name, inst in aws_instance.this : name => inst.public_ip
  }
}

output "private_ips" {
  description = "Map of private IP addresses by name"
  value = {
    for name, inst in aws_instance.this : name => inst.private_ip
  }
}

output "instance_arns" {
  description = "Map of ARNs of EC2 instances by name"
  value = {
    for name, inst in aws_instance.this : name => inst.arn
  }
}
