variable "vpc_id" {
  description = "ID of the VPC where security groups will be created"
  type        = string
}

variable "env_prefix" {
  description = "Environment prefix for resource tagging"
  type        = string
}

variable "my_ip" {
  description = "Codespace egress IPv4 address in CIDR format (/32) for SSH access"
  type        = string
}
