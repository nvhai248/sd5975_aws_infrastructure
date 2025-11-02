# EKS cluster (Amazon EKS) provisioned via the community module.
# This module configures the control plane, managed node groups, IRSA and selected managed addons.
module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "19.15.3"

  # Cluster identity
  cluster_name    = var.eks_cluster_name
  cluster_version = var.k8s_version

  # Networking: VPC and subnets used by the control plane and nodes
  vpc_id                   = var.vpc_id
  control_plane_subnet_ids = var.control_plane_subnet_ids
  subnet_ids               = var.eks_node_groups_subnet_ids

  # API server endpoint access
  # Allow both private and public access to the cluster endpoint
  cluster_endpoint_private_access = true
  cluster_endpoint_public_access  = true

  # IAM Roles for Service Accounts (IRSA)
  # Create an OIDC provider so pods can assume IAM roles (recommended for least privilege)
  enable_irsa = true

  # Managed cluster addons (kept up-to-date where requested)
  # See AWS EKS addons docs for details: https://docs.aws.amazon.com/eks/latest/userguide/eks-add-ons.html
  cluster_addons = {
    # DNS for the cluster (CoreDNS)
    coredns = {
      preserve    = true # do not delete if removed from config
      most_recent = true # use the latest available compatible addon version
    }

    # kube-proxy for service networking on worker nodes
    kube-proxy = {
      most_recent = true
    }

    # AWS VPC CNI for pod networking with native VPC integration
    vpc-cni = {
      most_recent = true
    }
  }

  # Managed node groups configuration (map of node groups)
  eks_managed_node_groups = var.workers_config
}
