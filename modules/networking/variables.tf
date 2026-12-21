variable "name_prefix" {
  description = "Prefix applied to networking resource names"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "Two CIDR blocks for public subnets"
  type        = list(string)
}

variable "allowed_ssh_cidr" {
  description = "Optional CIDR for SSH access; empty disables port 22"
  type        = string
  default     = ""
}