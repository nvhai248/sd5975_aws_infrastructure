# Outputs from the EKS module — friendly, human-readable descriptions for operators
# Use these values to configure kubectl, IAM OIDC providers, and client tools.

# Base64-encoded certificate authority data for establishing TLS to the cluster.
output "cluster_certificate_authority_data" {
  description = "Base64-encoded CA certificate used to verify the EKS control plane's TLS certificate."
  value       = module.cluster.cluster_certificate_authority_data
}

# URL of the Kubernetes API server (use with kubeconfig or API clients).
output "cluster_endpoint" {
  description = "Kubernetes API server endpoint URL for interacting with the EKS cluster."
  value       = module.cluster.cluster_endpoint
}

# OpenID Connect issuer URL exposed by the EKS control plane (for IAM OIDC integration).
output "cluster_oidc_issuer_url" {
  description = "OIDC issuer URL published by the EKS control plane (used when creating an IAM OIDC provider)."
  value       = module.cluster.cluster_oidc_issuer_url
}
