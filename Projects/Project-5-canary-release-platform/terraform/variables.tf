variable "aws_region" { default = "us-east-1" }
variable "project_name" { default = "Project5" }
variable "instance_type" { default = "t2.micro" }
variable "key_name" { type = string }
variable "admin_cidr" { type = string }

variable "deployment_mode" {
  type    = string
  default = "canary"
  validation {
    condition     = contains(["stable", "canary", "promoted"], var.deployment_mode)
    error_message = "deployment_mode must be stable, canary, or promoted."
  }
}

variable "canary_weight" {
  type    = number
  default = 1
  validation {
    condition     = var.canary_weight >= 0 && var.canary_weight <= 10
    error_message = "canary_weight must be between 0 and 10."
  }
}
