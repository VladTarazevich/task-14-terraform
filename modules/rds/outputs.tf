output "endpoint" {
  description = "DNS address of the RDS instance"
  value       = aws_db_instance.database.address
}

output "port" {
  description = "Port on which the database is listening"
  value       = aws_db_instance.database.port
}

output "db_name" {
  description = "Name of the database"
  value       = var.db_name
}

output "username" {
  description = "Admin username for the database"
  value       = var.db_username
  sensitive   = true
}

output "rds_id" {
  description = "Identifier of the RDS instance"
  value       = aws_db_instance.database.id
}

output "rds_arn" {
  description = "ARN of the RDS instance"
  value       = aws_db_instance.database.arn
}
