variable "project_name" {
  description = "Project name used for resource tagging and naming"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs for the ALB"
  type        = list(string)
}

variable "private_app_subnet_ids" {
  description = "List of private application subnet IDs for the ASG"
  type        = list(string)
}

variable "alb_sg_id" {
  description = "Security Group ID for the ALB"
  type        = string
}

variable "app_sg_id" {
  description = "Security Group ID for the EC2 instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type (Free Tier friendly)"
  type        = string
  default     = "t3.micro"
}

variable "user_data_path" {
  description = "Path to the user_data.sh script"
  type        = string
}

variable "min_size" {
  description = "Minimum number of instances in the ASG"
  type        = number
  default     = 1
}

variable "desired_capacity" {
  description = "Desired number of instances in the ASG"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Maximum number of instances in the ASG"
  type        = number
  default     = 3
}