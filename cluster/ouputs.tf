# VPC and subnet outputs
output "vpc_id" {
  description = "ID of the VPC created for the cluster."
  value       = module.vpc_with_subnets.vpc_id
}

output "private_subnets" {
  description = "List of private subnet IDs (one per Availability Zone) used by the cluster."
  value       = module.vpc_with_subnets.private_subnets
}

output "public_subnets" {
  description = "List of public subnet IDs (one per Availability Zone) available in the VPC."
  value       = module.vpc_with_subnets.public_subnets
}

# EKS cluster connectivity outputs
output "cluster_certificate_authority_data" {
  description = "Base64-encoded CA certificate data required to authenticate to the EKS API."
  value       = module.eks_with_node_group.cluster_certificate_authority_data
}

output "cluster_endpoint" {
  description = "Kubernetes API endpoint URL for the EKS cluster."
  value       = module.eks_with_node_group.cluster_endpoint
}

output "cluster_oidc_issuer_url" {
  description = "OpenID Connect issuer URL provided by the EKS cluster for IAM/OIDC integrations."
  value       = module.eks_with_node_group.cluster_oidc_issuer_url
}
