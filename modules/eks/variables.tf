# EKS module input variables
# Provide clear, concise descriptions for each variable to improve readability.

variable "eks_cluster_name" {
  type        = string
  description = "The friendly name of the EKS cluster."
}

variable "k8s_version" {
  type        = string
  description = "Kubernetes control plane version to create (e.g. \"1.27\")."
  default     = "1.27"
}

# Subnets that will host the EKS control plane (private or public as required).
variable "control_plane_subnet_ids" {
  type        = list(string)
  description = "List of subnet IDs where the EKS control plane will be deployed."
}

# Subnets to use for worker node groups (typically private subnets).
variable "eks_node_groups_subnet_ids" {
  type        = list(string)
  description = "List of subnet IDs for EKS node groups (worker nodes)."
}

# VPC where cluster-level resources (security groups, endpoints, etc.) are created.
variable "vpc_id" {
  type        = string
  description = "ID of the VPC that will contain the EKS cluster resources."
}

# Map of worker group definitions. Each key is a group name with settings:
# min_size, max_size, desired_size, instance_types (list), capacity_type (ON_DEMAND or SPOT).
variable "workers_config" {
  type        = map(any)
  description = "Map of worker group configurations. Defaults to a single 'worker' group."
  default = {
    worker = {
      min_size     = 1
      max_size     = 2
      desired_size = 1

      instance_types = ["t3.large"]
      capacity_type  = "SPOT"
    }
  }
}
