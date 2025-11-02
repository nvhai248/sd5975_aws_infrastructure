// Variables for VPC and subnets module.
// Clear, user-friendly descriptions and short inline comments for maintainability.

variable "name" {
  // Human-friendly name for the VPC.
  type        = string
  description = "Name used to identify the VPC and its resources."
}

variable "vpc_cidr" {
  // CIDR block for the VPC (example provided).
  type        = string
  description = <<EOT
CIDR block for the VPC, for example: 10.0.0.0/16
Provide a valid IPv4 network in CIDR notation.
EOT
}

variable "enable_nat_gateway" {
  // Enable provisioning of NAT Gateways for private subnets.
  description = "When true, NAT Gateways will be created to allow outbound internet access from private subnets."
  type        = bool
  default     = true
}

variable "single_nat_gateway" {
  // Use a single shared NAT Gateway across the VPC.
  description = "When true, a single NAT Gateway will be shared across private subnets (cost-saving option)."
  type        = bool
  default     = false
}

variable "one_nat_gateway_per_az" {
  // Control whether to create one NAT Gateway per availability zone.
  description = "When true, create at most one NAT Gateway in each availability zone to increase fault tolerance."
  type        = bool
  default     = true
}

variable "enable_dns_hostnames" {
  // Enable DNS hostnames for instances in the VPC.
  description = "When true, EC2 instances launched in the VPC receive DNS hostnames."
  type        = bool
  default     = true
}

variable "enable_dns_support" {
  // Enable DNS resolution within the VPC.
  description = "When true, enable DNS resolution (AmazonProvidedDNS) for the VPC."
  type        = bool
  default     = true
}

variable "tags" {
  // Global tags applied to all resources created by this module.
  description = "A map of tags to apply to all VPC and subnet resources. Defaults to an empty map."
  type        = map(string)
  default     = {}
}

variable "additional_public_subnet_tags" {
  // Extra tags for public subnets only.
  description = "Additional tags to apply specifically to public subnets. Merged with global tags."
  type        = map(string)
  default     = {}
}

variable "additional_private_subnet_tags" {
  // Extra tags for private subnets only.
  description = "Additional tags to apply specifically to private subnets. Merged with global tags."
  type        = map(string)
  default     = {}
}

variable "create_igw" {
  // Controls creation of an Internet Gateway and associated public routes.
  description = "When true, an Internet Gateway and the required public route entries will be created."
  type        = bool
  default     = true
}

variable "instance_tenancy" {
  // Instance tenancy option for the VPC.
  description = "Default tenancy for instances in the VPC. Valid values: 'default' or 'dedicated'."
  type        = string
  default     = "default"
}
