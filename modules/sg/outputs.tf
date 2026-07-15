output "bastion_sg_id" {
  description = "ID of the Bastion Security Group"
  value       = aws_security_group.bastion.id
}

output "app_sg_id" {
  description = "ID of the Application Security Group"
  value       = aws_security_group.app.id
}

output "rds_sg_id" {
  description = "ID of the RDS Security Group"
  value       = aws_security_group.rds.id
}
