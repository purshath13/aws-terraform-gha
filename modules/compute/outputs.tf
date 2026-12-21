output "ec2_instance_id" {
  description = "ID of the web server EC2 instance"
  value       = aws_instance.web.id
}

output "elastic_ip" {
  description = "Elastic IP attached to the web server"
  value       = aws_eip.web.public_ip
}

output "iam_role_name" {
  description = "Name of the least-privilege IAM Role attached to EC2"
  value       = aws_iam_role.ec2.name
}

output "iam_instance_profile_name" {
  description = "Name of the EC2 Instance Profile"
  value       = aws_iam_instance_profile.ec2.name
}