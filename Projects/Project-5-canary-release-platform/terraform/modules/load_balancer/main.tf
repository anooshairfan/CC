variable "project_name" {}
variable "ami_id" {}
variable "instance_type" {}
variable "key_name" {}
variable "subnet_id" {}
variable "sg_id" {}

resource "aws_instance" "lb" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.sg_id]

  tags = {
    Name    = "${var.project_name}-nginx-lb"
    Role    = "load_balancer"
    Project = var.project_name
  }
}

output "public_ip" { value = aws_instance.lb.public_ip }
output "private_ip" { value = aws_instance.lb.private_ip }
