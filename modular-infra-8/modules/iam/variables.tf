variable "user_names" {
  description = "List of IAM user names to create"
  type        = list(string)
  validation {
    condition     = length(var.user_names) == 3
    error_message = "Exactly 3 user names must be provided."
  }
}

variable "group_name" {
  description = "Name of the IAM group"
  type        = string
}

variable "group_policy_name" {
  description = "Name of the policy to attach to the group"
  type        = string
  default     = "group-policy"
}

variable "group_policy_statements" {
  description = "Policy statements for the group policy"
  type = list(object({
    effect   = string
    actions  = list(string)
    resources = list(string)
  }))
  default = [
    {
      effect   = "Allow"
      actions  = ["s3:GetObject", "s3:ListBucket"]
      resources = ["*"]
    }
  ]
}

variable "independent_user_policy_name" {
  description = "Name of the policy for the independent user"
  type        = string
  default     = "independent-user-policy"
}

variable "independent_user_policy_statements" {
  description = "Policy statements for the independent user policy"
  type = list(object({
    effect   = string
    actions  = list(string)
    resources = list(string)
  }))
  default = [
    {
      effect   = "Allow"
      actions  = ["ec2:Describe*", "s3:GetObject"]
      resources = ["*"]
    }
  ]
}
