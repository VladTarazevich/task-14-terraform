variable "project_name" { type = string }

variable "private_subnet_ids" {
  type = list(string)
  description = "Private subnet IDs"
}

variable "rds_sg_id" {
  type = string
  description = "ID Security Group for RDS from SG"
}

variable "db_name" {
  type = string
  sensitive = true
}
variable "db_username" {
  type = string
  sensitive = true
}

variable "db_config" {
  type = object({
    engine = string
    engine_version = string
    instance_class = string
    allocated_storage = number
    storage_type = optional(string, "gp3")
    skip_final_snapshot = optional(bool, true)
    deletion_protection = optional(bool, false)
  })

  description = "bd config"
}
