variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "budget_limit" {
  description = "Monthly AWS budget limit in USD"
  type        = number
  default     = 20
}

variable "alert_email" {
  description = "Email address receiving budget notifications"
  type        = string
}

variable "alert_threshold" {
  description = "Percentage of the budget that triggers an alert"
  type        = number
  default     = 80
}
