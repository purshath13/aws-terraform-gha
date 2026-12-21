variable "name_prefix" {
  description = "Prefix applied to compute and IAM resource names"
  type        = string
}

variable "project_name" {
  description = "Deployment name displayed on the landing page"
  type        = string
}

variable "environment" {
  description = "Environment name displayed on the landing page"
  type        = string
}

variable "aws_region" {
  description = "AWS region displayed on the landing page"
  type        = string
}

variable "subnet_id" {
  description = "Public subnet ID where the EC2 instance launches"
  type        = string
}

variable "security_group_id" {
  description = "Security Group ID attached to the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "ami_id" {
  description = "Explicit AMI ID, or empty string for dynamic Ubuntu 24.04 lookup"
  type        = string
  default     = ""
}

variable "s3_bucket_name" {
  description = "Application S3 bucket name for scoped EC2 read access"
  type        = string
}

variable "s3_bucket_arn" {
  description = "Application S3 bucket ARN for least-privilege IAM policy"
  type        = string
}