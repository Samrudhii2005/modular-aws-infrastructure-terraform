output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

output "vpc_cidr_block" {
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
  value       = try(module.vpc.igw_id, "N/A")
}

output "nat_gateway_ids" {
  description = "IDs of NAT Gateways"
  value       = try(module.vpc.natgw_ids, [])
}

output "availability_zones" {
  description = "List of availability zones used"
  value       = try(module.vpc.azs, [])
}
