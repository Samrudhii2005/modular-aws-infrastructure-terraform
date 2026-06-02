terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Uncomment and configure for remote state
  # backend "s3" {
  #   bucket = "your-terraform-state-bucket"
  #   key    = "production/terraform.tfstate"
  #   region = "us-east-1"
  # }
}

provider "aws" {
  region     = var.aws_region
  access_key = var.aws_access_key
  secret_key = var.aws_secret_key

  default_tags {
    tags = {
      Environment = "prod"
      ManagedBy   = "Terraform"
      Project     = "lab8-modular-infrastructure"
    }
  }
}

# IAM Module - Creates 3 users, adds 2 to group, 1 remains independent
module "iam" {
  source = "../modules/iam"

  user_names = var.iam_user_names
  group_name = var.iam_group_name

  group_policy_name = "prod_group_policy_2074"
  group_policy_statements = [
    {
      effect   = "Allow"
      actions  = ["s3:GetObject", "s3:ListBucket", "ec2:Describe*", "rds:Describe*"]
      resources = ["*"]
    }
  ]

  independent_user_policy_name = "prod_independent_user_policy_2082"
  independent_user_policy_statements = [
    {
      effect   = "Allow"
      actions  = ["ec2:Describe*", "s3:GetObject", "cloudwatch:GetMetricData", "logs:GetLogEvents"]
      resources = ["*"]
    }
  ]
}

# VPC Module - Local wrapper module using Terraform Registry
module "vpc" {
  source = "../modules/vpc"

  vpc_name = var.vpc_name
  vpc_cidr = var.vpc_cidr

  availability_zones = ["${var.aws_region}a", "${var.aws_region}b", "${var.aws_region}c"]
  public_subnets     = ["10.2.1.0/24", "10.2.2.0/24", "10.2.3.0/24"]
  private_subnets    = ["10.2.4.0/24", "10.2.5.0/24", "10.2.6.0/24"]

  enable_nat_gateway     = true
  enable_vpn_gateway     = false
  enable_dns_hostnames   = true
  enable_dns_support     = true
  single_nat_gateway     = true
  one_nat_gateway_per_az = false

  public_subnet_tags = {
    Name = "public_subnet_prod_2066"
  }

  private_subnet_tags = {
    Name = "private_subnet_prod_2066"
  }

  tags = {
    Environment = "prod"
  }
}

# EC2 Module - t3.medium instance in Private subnet
module "ec2" {
  source = "../modules/ec2"

  ami_name_filter = "ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"
  instance_type   = var.ec2_instance_type
  subnet_id       = module.vpc.private_subnets[0]
  vpc_id          = module.vpc.vpc_id
  instance_name   = "ec2_app_server_2074"

  # Private instance in private subnet (no public IP)
  associate_public_ip = false

  ingress_rules = [
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["10.2.0.0/16"]  # Only allow SSH from within VPC
    },
    {
      from_port   = 8080
      to_port     = 8080
      protocol    = "tcp"
      cidr_blocks = ["10.2.0.0/16"]  # App port accessible from VPC
    }
  ]

  egress_rules = [
    {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}
