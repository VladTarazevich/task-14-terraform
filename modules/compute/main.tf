resource "aws_instance" "this" {
  for_each = var.instances
  ami = each.value.ami_id != null ? each.value.ami_id : var.default_ami_id
  instance_type = each.value.instance_type
  subnet_id     = each.value.subnet_id
  
  vpc_security_group_ids = var.security_group_ids
  
  key_name      = var.key_name

  user_data     = each.value.user_data

  tags = {
    Name = "${var.project_name}-${each.key}"
  }
}

