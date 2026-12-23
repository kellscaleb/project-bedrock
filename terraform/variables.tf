variable "aws_region" {
  description = "AWS region for Project Bedrock"
  type        = string
  default     = "us-east-1"
}

variable "use_emulator" {
  description = "Route Terraform requests to the local AWS emulator"
  type        = bool
  default     = false
}

variable "student_id" {
  description = "Lowercase alphanumeric student ID"
  type        = string
  default     = "altsoebar0260296"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "project-bedrock"
}

variable "project_tag" {
  description = "Project identification tag"
  type        = string
  default     = "baraka-2026-capstone"
}

variable "vpc_cidr" {
  description = "CIDR range for the project VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "project-bedrock-cluster"
}

variable "github_repo" {
  description = "GitHub repository"
  type        = string
  default     = "kellscaleb/project-bedrock"
}

variable "alert_email" {
  description = "Email address for budget notifications"
  type        = string
}

variable "budget_limit" {
  description = "Monthly budget in USD"
  type        = number
  default     = 20
}

variable "node_desired_capacity" {
  description = "Desired number of EKS worker nodes"
  type        = number
  default     = 3
}

variable "node_min_capacity" {
  description = "Minimum number of EKS worker nodes"
  type        = number
  default     = 2
}

variable "node_max_capacity" {
  description = "Maximum number of EKS worker nodes"
  type        = number
  default     = 3
}
