# EKS module outputs
# These outputs expose essential information about the created EKS cluster
# for use by other modules, tooling or kubeconfig generation.

output "cluster_arn" {
  # The unique Amazon Resource Name (ARN) that identifies the EKS cluster.
  description = "The Amazon Resource Name (ARN) that uniquely identifies the EKS cluster."
  value       = module.eks.cluster_arn
}

output "cluster_certificate_authority_data" {
  # Base64-encoded certificate authority data required to securely talk to the API server.
  description = "Base64-encoded certificate authority data required to securely communicate with the Kubernetes API server."
  value       = module.eks.cluster_certificate_authority_data
}

output "cluster_endpoint" {
  # The HTTPS endpoint of the Kubernetes API server for the cluster.
  description = "The HTTPS endpoint for the Kubernetes API server of the EKS cluster."
  value       = module.eks.cluster_endpoint
}

output "cluster_oidc_issuer_url" {
  # The OIDC issuer URL for the cluster's built-in identity provider.
  description = "The OpenID Connect (OIDC) issuer URL provided by the EKS cluster for identity federation."
  value       = module.eks.cluster_oidc_issuer_url
}

output "oidc_provider" {
  # The OIDC provider identifier (issuer host) without the https:// prefix.
  description = "The OIDC provider host (issuer) for IAM Roles for Service Accounts, without the leading 'https://'."
  value       = module.eks.oidc_provider
}

output "oidc_provider_arn" {
  # The ARN of the created IAM OIDC provider associated with the cluster.
  description = "The ARN of the IAM OpenID Connect (OIDC) provider associated with the EKS cluster."
  value       = module.eks.oidc_provider_arn
}
