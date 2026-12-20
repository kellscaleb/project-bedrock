output "aws_account_id" {
  description = "AWS account ID returned by the configured provider"
  value       = data.aws_caller_identity.current.account_id
}

output "aws_caller_arn" {
  description = "Identity ARN returned by the configured provider"
  value       = data.aws_caller_identity.current.arn
}

output "vpc_id" {
  description = "ID of the Project Bedrock VPC"
  value       = module.networking.vpc_id
}

output "vpc_cidr_block" {
  description = "CIDR block of the Project Bedrock VPC"
  value       = module.networking.vpc_cidr_block
}

output "nat_gateway_id" {
  description = "ID of the Project Bedrock NAT Gateway"
  value       = module.networking.nat_gateway_id
}

output "nat_elastic_ip" {
  description = "Public IP address allocated to the NAT Gateway"
  value       = module.networking.nat_elastic_ip
}

output "public_route_table_id" {
  description = "ID of the public route table"
  value       = module.networking.public_route_table_id
}

output "private_route_table_id" {
  description = "ID of the private route table"
  value       = module.networking.private_route_table_id
}

output "ecr_repository_names" {
  description = "Names of all Project Bedrock ECR repositories"
  value       = module.ecr.repository_names
}

output "ecr_repository_urls" {
  description = "URLs of all Project Bedrock ECR repositories"
  value       = module.ecr.repository_urls
}

output "ecr_repository_arns" {
  description = "ARNs of all Project Bedrock ECR repositories"
  value       = module.ecr.repository_arns
}
