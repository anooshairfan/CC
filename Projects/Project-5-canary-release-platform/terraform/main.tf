provider "aws" {
  region = var.aws_region
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

module "network" {
  source       = "./modules/network"
  project_name = var.project_name
  admin_cidr   = var.admin_cidr
}

module "load_balancer" {
  source        = "./modules/load_balancer"
  project_name  = var.project_name
  ami_id        = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  key_name      = var.key_name
  subnet_id     = module.network.subnet_id
  sg_id         = module.network.lb_sg_id
}

module "backends" {
  source        = "./modules/backends"
  project_name  = var.project_name
  ami_id        = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  key_name      = var.key_name
  subnet_id     = module.network.subnet_id
  sg_id         = module.network.backend_sg_id
  backends = {
    stable-1 = { role = "stable", version = "v1" }
    stable-2 = { role = "stable", version = "v1" }
    canary-1 = { role = "canary", version = "v1" }
  }
}
