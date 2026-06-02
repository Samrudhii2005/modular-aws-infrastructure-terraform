output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnets" {
  value = module.vpc.public_subnets
}

output "private_subnets" {
  value = module.vpc.private_subnets
}

output "ec2_instance_id" {
  value = module.ec2.instance_id
}

output "ec2_instance_public_ip" {
  value = module.ec2.instance_public_ip
}

output "ec2_instance_private_ip" {
  value = module.ec2.instance_private_ip
}

output "ec2_instance_ami" {
  value = module.ec2.instance_ami_id
}

output "iam_group_name" {
  value = module.iam.group_name
}

output "iam_user_names" {
  value = module.iam.user_names
}