variable "project_name" {
  description = "Project name used for resource tagging and naming"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "List of two availability zones for Multi-AZ deployment"
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets (ALB layer)"
  type        = list(string)
}

variable "private_app_subnet_cidrs" {
  description = "CIDR blocks for private application subnets (EC2 ASG layer)"
  type        = list(string)
}

variable "private_db_subnet_cidrs" {
  description = "CIDR blocks for private database subnets (RDS layer)"
  type        = list(string)
}

variable "enable_nat_gateway" {
  description = "Set to true to create a single NAT Gateway (incurs hourly AWS cost)"
  type        = bool
  default     = false
}