output "user_names" {
  description = "List of IAM user names created"
  value       = var.user_names
}

output "group_name" {
  description = "Name of the IAM group"
  value       = aws_iam_group.main.name
}

output "group_users" {
  description = "Users added to the group"
  value       = slice(var.user_names, 0, 2)
}

output "independent_user" {
  description = "User that remains independent (not in group)"
  value       = var.user_names[2]
}

output "login_profile_passwords" {
  description = "Temporary passwords for IAM users (sensitive)"
  value = {
    for user, profile in aws_iam_user_login_profile.users : user => profile.password
  }
  sensitive = true
}

output "console_login_url" {
  description = "AWS Console login URL"
  value       = "https://signin.aws.amazon.com/console"
}

# Data source to get account ID
data "aws_caller_identity" "current" {}
