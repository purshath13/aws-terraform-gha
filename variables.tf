variable "aws_region" {
  description = "AWS region where infrastructure will be provisioned"
  type        = string
  default     = "us-east-2"
}

variable "project_name" {
  description = "Prefix used for resource naming and tags"
  type        = string
  default     = "aws-infra-gha"
}

variable "environment" {
  description = "Deployment environment name (e.g. dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "List of two CIDR blocks for public subnets across two AZs"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]

  validation {
    condition     = length(var.public_subnet_cidrs) == 2
    error_message = "Provide exactly two public subnet CIDR blocks."
  }
}

variable "instance_type" {
  description = "EC2 instance type (t3.micro or t2.micro depending on regional Free Tier eligibility)"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "Optional explicit AMI ID. Leave empty to fetch the latest Ubuntu 24.04 LTS AMI dynamically."
  type        = string
  default     = ""
}

variable "allowed_ssh_cidr" {
  description = "Optional /32 CIDR allowed for SSH (leave empty to enforce SSM Session Manager only)"
  type        = string
  default     = ""
}