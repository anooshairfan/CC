variable "env_prefix" {
  description = "Environment prefix for naming and tagging resources"
  type        = string
}

variable "instance_name" {
  description = "Name of the web server instance (e.g., web-1, web-2, web-3, nginx)"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for the EC2 instance"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where the instance will be launched"
  type        = string
}

variable "security_group_id" {
  description = "Security group ID attached to the instance"
  type        = string
}

variable "public_key" {
  description = "Local file path to the SSH public key"
  type        = string
}

variable "script_path" {
  description = "Path to the User Data setup script relative to the root module"
  type        = string
}

variable "instance_suffix" {
  description = "Unique suffix used for the EC2 key pair name"
  type        = string
}

variable "common_tags" {
  description = "Common tags to apply to the instance and key pair"
  type        = map(string)
}
