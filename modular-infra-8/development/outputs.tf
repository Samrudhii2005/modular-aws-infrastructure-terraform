# IAM Outputs
output "iam_user_names" {
  description = "List of IAM user names created"
  value       = module.iam.user_names
}

output "iam_group_name" {
  description = "Name of the IAM group"
  value       = module.iam.group_name
}

output "iam_group_users" {
  description = "Users added to the IAM group"
  value       = module.iam.group_users
}

output "iam_independent_user" {
  description = "User that remains independent (not in group)"
  value       = module.iam.independent_user
}

output "iam_login_profile_passwords" {
  description = "Temporary passwords for IAM users"
  value       = module.iam.login_profile_passwords
  sensitive   = true
}

output "iam_console_login_url" {
  description = "AWS Console login URL"
  value       = module.iam.console_login_url
}

# VPC Outputs
output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

output "vpc_cidr" {
  description = "CIDR block of the VPC"
  value       = module.vpc.vpc_cidr_block
}

output "public_subnets" {
  description = "List of public subnet IDs"
  value       = module.vpc.public_subnets
}

output "private_subnets" {
  description = "List of private subnet IDs"
  value       = module.vpc.private_subnets
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = module.vpc.internet_gateway_id
}

# EC2 Outputs
output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = module.ec2.instance_id
}

output "ec2_instance_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = module.ec2.instance_public_ip
}

output "ec2_instance_private_ip" {
  description = "Private IP of the EC2 instance"
  value       = module.ec2.instance_private_ip
}

output "ec2_instance_ami" {
  description = "AMI ID used for EC2 instance"
  value       = module.ec2.ubuntu_ami_id
}
