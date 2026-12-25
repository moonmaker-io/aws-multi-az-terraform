variable "project_name" {
  description = "Project name used for resource tagging and naming"
  type        = string
}

variable "private_db_subnet_ids" {
  description = "List of private database subnet IDs for RDS"
  type        = list(string)
}

variable "db_sg_id" {
  description = "Security Group ID for the RDS instance"
  type        = string
}

variable "db_name" {
  description = "Initial database name"
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "Master username for RDS"
  type        = string
  default     = "dbadmin"
}

variable "db_password" {
  description = "Master password for RDS"
  type        = string
  sensitive   = true
}

variable "instance_class" {
  description = "RDS instance class (Free Tier friendly)"
  type        = string
  default     = "db.t3.micro"
}

variable "multi_az" {
  description = "Enable Multi-AZ deployment for high availability"
  type        = bool
  default     = false
}