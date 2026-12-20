output "budget_name" {
  description = "Name of the Project Bedrock monthly budget"
  value       = aws_budgets_budget.project.name
}

output "budget_limit" {
  description = "Monthly budget limit in USD"
  value       = aws_budgets_budget.project.limit_amount
}
