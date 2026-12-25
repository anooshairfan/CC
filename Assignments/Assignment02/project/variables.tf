variable "aws_region" {
  description = "AWS region where resources will be deployed"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for the subnet and EC2 instances"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the Amazon Linux 2023 x86-64 EC2 instances"
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr_block))
    error_message = "vpc_cidr_block must be a valid IPv4 CIDR block (e.g., 10.0.0.0/16)."
  }
}

variable "subnet_cidr_block" {
  description = "CIDR block for the public subnet (must be within the VPC CIDR)"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.subnet_cidr_block))
    error_message = "subnet_cidr_block must be a valid IPv4 CIDR block (e.g., 10.0.10.0/24)."
  }
}

variable "env_prefix" {
  description = "Unique environment prefix used to tag and name resources"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the servers"
  type        = string
}

variable "public_key" {
  description = "Local file path to the SSH public key"
  type        = string
}

variable "backend_servers" {
  description = "List of backend web servers with distinct names web-1, web-2, and web-3"
  type = list(object({
    name        = string
    suffix      = string
    script_path = string
  }))

  validation {
    condition     = toset([for s in var.backend_servers : s.name]) == toset(["web-1", "web-2", "web-3"]) && length(var.backend_servers) == 3
    error_message = "backend_servers must contain exactly three entries with distinct names: web-1, web-2, and web-3."
  }
}
