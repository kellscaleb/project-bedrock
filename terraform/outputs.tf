output "aws_account_id" {
  description = "AWS account ID returned by the configured provider"
  value       = data.aws_caller_identity.current.account_id
}

output "aws_caller_arn" {
  description = "Identity ARN returned by the configured provider"
  value       = data.aws_caller_identity.current.arn
}
