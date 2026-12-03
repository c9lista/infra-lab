# Settings you can change without touching the main code.
# Put your own values in terraform.tfvars (that file is not uploaded to GitHub).

variable "project" {
  description = "Name used for tags and resource names."
  type        = string
  default     = "infra-lab"
}

variable "region" {
  description = "AWS region. ap-southeast-1 is Singapore."
  type        = string
  default     = "ap-southeast-1"
}

variable "instance_type" {
  description = "Server size. t3.micro is small and cheap."
  type        = string
  default     = "t3.micro"
}

variable "my_ip_cidr" {
  description = "Your own public IP with /32 at the end, e.g. 203.0.113.10/32. Only this IP can SSH in."
  type        = string

  validation {
    condition     = can(cidrhost(var.my_ip_cidr, 0)) && endswith(var.my_ip_cidr, "/32")
    error_message = "Use your own IP followed by /32, for example 203.0.113.10/32."
  }
}

variable "public_key_path" {
  description = "Path to your SSH public key on your laptop."
  type        = string
  default     = "~/.ssh/infra-lab.pub"
}

variable "alert_email" {
  description = "Email that gets a warning if AWS spending passes the budget."
  type        = string
}

variable "monthly_budget_usd" {
  description = "Monthly spending limit for the alert, in US dollars."
  type        = string
  default     = "5"
}
