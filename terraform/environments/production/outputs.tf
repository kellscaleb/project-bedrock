output "vpc_id" {
  value = module.networking.vpc_id
}

output "ecr_repository_urls" {
  value = module.ecr.repository_urls
}

output "redis_endpoint" {
  value = module.redis.redis_endpoint
}

output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "github_actions_role_arn" {
  value = module.iam.github_actions_role_arn
}

output "readonly_iam_user" {
  value = module.iam.readonly_user_name
}

output "monthly_budget_name" {
  value = module.budget.budget_name
}
