# Outputs exported by the vpc-subnets module
# These provide friendly, human-readable identifiers and lists for resources
# created or referenced by the module (VPC, subnets, route tables, NAT, IGW).

output "vpc_id" {
  # ID of the VPC created or referenced by this module.
  description = "VPC ID"
  value       = module.vpc_and_subnets.vpc_id
}

output "private_subnets" {
  # Ordered list of private subnet IDs (typically one per availability zone).
  description = "Private subnet IDs"
  value       = module.vpc_and_subnets.private_subnets
}

output "public_subnets" {
  # Ordered list of public subnet IDs (typically one per availability zone).
  description = "Public subnet IDs"
  value       = module.vpc_and_subnets.public_subnets
}

output "public_route_table_ids" {
  # IDs of route tables used for public subnets.
  description = "Public route table IDs"
  value       = module.vpc_and_subnets.public_route_table_ids
}

output "private_route_table_ids" {
  # IDs of route tables used for private subnets.
  description = "Private route table IDs"
  value       = module.vpc_and_subnets.private_route_table_ids
}

output "nat_ids" {
  # Allocation IDs of the Elastic IPs created for NAT Gateways.
  description = "Elastic IP allocation IDs for NAT Gateways"
  value       = module.vpc_and_subnets.nat_ids
}

output "nat_public_ips" {
  # Public IP addresses of the Elastic IPs allocated to NAT Gateways.
  description = "Public Elastic IPs for NAT Gateways"
  value       = module.vpc_and_subnets.nat_public_ips
}

output "natgw_ids" {
  # Resource IDs of the NAT Gateways provisioned for private subnet egress.
  description = "NAT Gateway IDs"
  value       = module.vpc_and_subnets.natgw_ids
}

output "igw_id" {
  # ID of the Internet Gateway attached to the VPC.
  description = "Internet Gateway ID"
  value       = module.vpc_and_subnets.igw_id
}
