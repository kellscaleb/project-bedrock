variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block assigned to the Project Bedrock VPC"
  type        = string
  default     = "10.0.0.0/16"
}
