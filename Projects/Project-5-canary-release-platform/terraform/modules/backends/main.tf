variable "project_name" {}
variable "ami_id" {}
variable "instance_type" {}
variable "key_name" {}
variable "subnet_id" {}
variable "sg_id" {}
variable "backends" {
  type = map(object({
    role    = string
    version = string
  }))
}

resource "aws_instance" "backend" {
  for_each               = var.backends
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.sg_id]

  tags = {
    Name    = "${var.project_name}-${each.key}"
    Role    = each.value.role
    Version = each.value.version
    Project = var.project_name
  }
}

output "backend_private_ips" {
  value = { for k, v in aws_instance.backend : k => v.private_ip }
}
output "backend_public_ips" {
  value = { for k, v in aws_instance.backend : k => v.public_ip }
}
