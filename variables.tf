/* Terraform input variables for AWS EKS infrastructure
    Clear, user-friendly descriptions and inline comments for readability.
*/

# AWS region where resources will be created (e.g., "us-west-2").
variable "region" {
  type        = string
  description = "AWS region to provision resources in (e.g., us-west-2)."
}

# Logical name for the VPC; used for naming and tagging created resources.
variable "vpc_name" {
  type        = string
  description = "Logical name for the VPC (used for tags and resource names)."
  default     = "eks-vpc"
}

# CIDR block to assign to the VPC (e.g., "10.0.0.0/16").
variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC (e.g., 10.0.0.0/16)."
  default     = "10.0.0.0/16"
}

# Name of the EKS cluster; appears in AWS Console and resource names.
variable "cluster_name" {
  type        = string
  description = "EKS cluster name (used for console display and resource naming)."
  default     = "devops-eks"
}

# Kubernetes version for the EKS control plane (format: major.minor, e.g., "1.29").
variable "k8s_version" {
  type        = string
  description = "Kubernetes version for the EKS control plane (e.g., 1.29)."
  default     = "1.29"
}
