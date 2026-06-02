# Create IAM users
resource "aws_iam_user" "users" {
  for_each = toset(var.user_names)
  name     = each.key

  tags = {
    ManagedBy = "Terraform"
  }
}

# Create IAM group
resource "aws_iam_group" "main" {
  name = var.group_name
}

# Add first 2 users to the group (users 0 and 1)
resource "aws_iam_group_membership" "main" {
  name  = "${var.group_name}-membership"
  group = aws_iam_group.main.name
  users = slice(var.user_names, 0, 2)
}

# Create group policy
resource "aws_iam_group_policy" "main" {
  name  = var.group_policy_name
  group = aws_iam_group.main.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = concat(
      [
        {
          Effect   = "Allow"
          Action   = "iam:ChangePassword"
          Resource = "arn:aws:iam::*:user/$${aws:username}"
        }
      ],
      [
        for stmt in var.group_policy_statements : {
          Effect   = stmt.effect
          Action   = stmt.actions
          Resource = stmt.resources
        }
      ]
    )
  })
}

# Create independent user policy (for the 3rd user who is not in the group)
resource "aws_iam_user_policy" "independent" {
  name = var.independent_user_policy_name
  user = aws_iam_user.users[var.user_names[2]].name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = concat(
      [
        {
          Effect   = "Allow"
          Action   = "iam:ChangePassword"
          Resource = "arn:aws:iam::*:user/$${aws:username}"
        }
      ],
      [
        for stmt in var.independent_user_policy_statements : {
          Effect   = stmt.effect
          Action   = stmt.actions
          Resource = stmt.resources
        }
      ]
    )
  })
}

# Create login profiles for all users
resource "aws_iam_user_login_profile" "users" {
  for_each                  = aws_iam_user.users
  user                      = each.value.name
  password_reset_required   = true

  lifecycle {
    ignore_changes = [password_length]
  }
}
