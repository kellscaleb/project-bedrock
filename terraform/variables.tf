variable "aws_region" {
  description = "AWS region for Project Bedrock"
  type        = string
  default     = "us-east-1"
}

variable "use_emulator" {
  description = "Set true to route Terraform API calls to the local AWS Emulator"
  type        = bool
  default     = false
}

variable "student_id" {
  description = "Lowercase alphanumeric student ID"
  type        = string
  default     = "altsoebar0260296"
}

variable "cluster_name" {
  description = "Name of the Amazon EKS cluster"
  type        = string
  default     = "project-bedrock-cluster"
}

variable "github_repo" {
  description = "GitHub repository (owner/repo) allowed to assume the GitHub Actions OIDC role"
  type        = string
  default     = "kellscaleb/project-bedrock"
}

variable "alert_email" {
  description = "Email address for AWS Budget 80% spend alerts"
  type        = string
  default     = "acquayecaleb@gmail.com"
}
