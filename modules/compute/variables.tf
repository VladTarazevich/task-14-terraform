variable "project_name" {
  type = string
}

variable "default_ami_id" {
  description = "Default AMI ID if it skipped in instance description"
  type = string
}

variable "instances" {
  type = map(object({
    instance_type = string
    subnet_id     = string
    user_data     = optional(string, null)
    ami_id        = optional(string)
  }))
  description = "Instance configuration map"
}

variable "security_group_ids" {
  type        = list(string)
  description = "Security group IDs"
}

variable "key_name" {
  type        = string
  description = "SSH key name"
}

