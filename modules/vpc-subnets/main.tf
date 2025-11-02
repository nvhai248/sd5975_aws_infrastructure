# vpc-subnets module
# Purpose:
# - Split the VPC CIDR into a set of subnet CIDRs (3 public, 3 private)
# - Provide those subnet CIDRs to the terraform-aws-modules/vpc module
# - Configure NAT gateways, IGW, and DNS options via module inputs
#
# Notes:
# - This file only computes subnet CIDRs and passes them to the vpc module.
# - The subnet sizing uses cidrsubnet with a fixed newbits value to subdivide the VPC.

# Retrieve available availability zones from the region
data "aws_availability_zones" "available" {}

locals {
  # newbits is the additional prefix length used to split the VPC into smaller subnets.
  # For example, if the VPC is /24 and newbits = 8, each subnet will be /32 (not recommended
  # for actual production; keep newbits appropriate for your VPC size).
  newbits = 8

  # Number of subnets required (3 public + 3 private = 6)
  netcount = 6

  # Divide the VPC CIDR into `netcount` contiguous subnet CIDRs.
  # cidrsubnet(var.vpc_cidr, local.newbits, i) returns the i-th subnet.
  all_subnets = [for i in range(local.netcount) : cidrsubnet(var.vpc_cidr, local.newbits, i)]

  # First three subnets reserved for public, next three for private
  public_subnets  = slice(local.all_subnets, 0, 3)
  private_subnets = slice(local.all_subnets, 3, 6)
}

# Create VPC, subnets, NATs, IGW, etc. using the standard Terraform AWS VPC module.
module "vpc_and_subnets" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.0.0"

  # Basic VPC metadata
  name = var.name
  cidr = var.vpc_cidr

  # Limit AZs to the first three available in the region
  azs = slice(data.aws_availability_zones.available.names, 0, 3)

  # Subnet CIDRs computed above
  public_subnets  = local.public_subnets
  private_subnets = local.private_subnets

  # NAT gateway topology
  enable_nat_gateway     = var.enable_nat_gateway
  single_nat_gateway     = var.single_nat_gateway
  one_nat_gateway_per_az = var.one_nat_gateway_per_az

  # DNS options for the VPC
  enable_dns_hostnames = var.enable_dns_hostnames
  enable_dns_support   = var.enable_dns_support

  # Tags applied to VPC and subnets
  tags                = var.tags
  public_subnet_tags  = var.additional_public_subnet_tags
  private_subnet_tags = var.additional_private_subnet_tags

  # Internet Gateway and tenancy
  create_igw       = var.create_igw
  instance_tenancy = var.instance_tenancy
}
