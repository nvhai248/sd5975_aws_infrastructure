# Main Terraform configuration
# - Creates a VPC with subnets using the local modules/vpc_and_subnets module
# - Creates an EKS cluster and managed node group using the local modules/eks module

# VPC + subnets module
module "vpc_with_subnets" {
  source   = "../modules/vpc-subnets"
  name     = var.vpc_name
  vpc_cidr = var.vpc_cidr
}

# EKS cluster + node group module
# Pass EKS settings and networking outputs from the VPC module
module "eks_with_node_group" {
  source = "../modules/eks"

  # EKS configuration
  eks_cluster_name = var.eks_cluster_name
  k8s_version      = var.k8s_version

  # Networking (from module.vpc_with_subnets)
  vpc_id                     = module.vpc_with_subnets.vpc_id
  eks_node_groups_subnet_ids = module.vpc_with_subnets.private_subnets
  control_plane_subnet_ids   = module.vpc_with_subnets.private_subnets
}
