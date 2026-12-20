variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "github_repo" {
  description = "GitHub repository allowed to assume the deployment role"
  type        = string
}

variable "github_branch" {
  description = "Git branch allowed to assume the deployment role"
  type        = string
  default     = "main"
}

variable "github_actions_role_name" {
  description = "IAM role assumed by GitHub Actions"
  type        = string
  default     = "bedrock-github-actions"
}

variable "readonly_user_name" {
  description = "IAM user with read-only access"
  type        = string
  default     = "bedrock-dev-view"
}
