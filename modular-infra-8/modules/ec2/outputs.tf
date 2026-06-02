output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.main.id
}

output "instance_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.main.public_ip
}

output "instance_private_ip" {
  description = "Private IP of the EC2 instance"
  value       = aws_instance.main.private_ip
}

output "instance_ami_id" {
  description = "AMI ID used for the EC2 instance"
  value       = aws_instance.main.ami
}

output "security_group_id" {
  description = "Security group ID associated with the instance"
  value       = aws_security_group.ec2_sg.id
}

output "ubuntu_ami_id" {
  description = "Latest Ubuntu 22.04 AMI ID"
  value       = data.aws_ami.ubuntu.id
}
