output "vpc_id" {
  description = "VPC ID"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.networking.public_subnet_ids
}

output "security_group_id" {
  description = "Web Security Group ID"
  value       = module.networking.security_group_id
}

output "ec2_instance_id" {
  description = "EC2 Instance ID"
  value       = module.compute.ec2_instance_id
}

output "elastic_ip" {
  description = "Elastic IP attached to the EC2 instance"
  value       = module.compute.elastic_ip
}

output "application_url" {
  description = "Public HTTP URL of the deployed landing page"
  value       = "http://${module.compute.elastic_ip}"
}

output "s3_bucket_name" {
  description = "Name of the secured S3 bucket"
  value       = aws_s3_bucket.app_assets.id
}

output "iam_role_name" {
  description = "Least-privilege IAM role name for EC2"
  value       = module.compute.iam_role_name
}