data "aws_caller_identity" "current" {}

output "region" {
  description = "AWS region"
  value       = var.aws_region
}

output "cluster_name" {
  description = "EKS cluster name"
  value       = aws_eks_cluster.bedrock.name
}

output "cluster_endpoint" {
  description = "EKS cluster API endpoint"
  value       = aws_eks_cluster.bedrock.endpoint
}

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.bedrock.id
}

output "ecr_repository_prefix" {
  description = "ECR repository prefix"
  value       = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${var.aws_region}.amazonaws.com/project-bedrock"
}

output "redis_endpoint" {
  description = "ElastiCache Redis endpoint"
  value       = aws_elasticache_cluster.cart_redis.cache_nodes[0].address
}

output "redis_secret_name" {
  description = "Secrets Manager secret name for Redis"
  value       = aws_secretsmanager_secret.cart_redis.name
}

output "github_actions_role_arn" {
  description = "ARN of the GitHub Actions OIDC IAM role"
  value       = aws_iam_role.github_actions.arn
}
