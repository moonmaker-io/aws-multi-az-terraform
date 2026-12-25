variable "project_name" {
  description = "Project name used for resource tagging and naming"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC where security groups will be created"
  type        = string
}

variable "app_port" {
  description = "Port on which the application runs on EC2 instances"
  type        = number
  default     = 80
}

variable "db_port" {
  description = "Port on which the database listens (5432 for PostgreSQL, 3306 for MySQL)"
  type        = number
  default     = 5432
}