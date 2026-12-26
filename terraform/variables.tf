variable "region" {
  type    = string
  default = "us-east-1"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
  validation {
    condition     = contains(["t2.micro", "t3.micro"], var.instance_type)
    error_message = "Use a free-tier size: t2.micro or t3.micro."
  }
}

variable "server_count" {
  type    = number
  default = 2
  validation {
    condition     = var.server_count >= 2 && var.server_count <= 4
    error_message = "server_count must be between 2 and 4."
  }
}

variable "admin_ip" {
  type        = string
  description = "IP of the control machine in CIDR form"
  validation {
    condition     = can(cidrhost(var.admin_ip, 0)) && endswith(var.admin_ip, "/32")
    error_message = "admin_ip must be a single address ending in /32."
  }
}

variable "public_key_path" {
  type    = string
  default = "~/.ssh/techfest.pub"
}
