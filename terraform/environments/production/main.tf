# --------------------------------------------------
# NETWORKING
# --------------------------------------------------

module "networking" {
  source = "../../modules/networking"

  project_name = var.project_name
  vpc_cidr     = var.vpc_cidr
}


# --------------------------------------------------
# ECR REPOSITORIES
# --------------------------------------------------

module "ecr" {
  source = "../../modules/ecr"

  project_name = var.project_name
}


# --------------------------------------------------
# REDIS
# --------------------------------------------------

module "redis" {
  source = "../../modules/redis"

  project_name       = var.project_name
  private_subnet_ids = module.networking.private_subnet_ids
}


# --------------------------------------------------
# EKS
# --------------------------------------------------

module "eks" {
  source = "../../modules/eks"

  project_name       = var.project_name
  cluster_name       = var.cluster_name
  private_subnet_ids = module.networking.private_subnet_ids

  desired_capacity = var.node_desired_capacity
  min_capacity     = var.node_min_capacity
  max_capacity     = var.node_max_capacity
}


# --------------------------------------------------
# IAM
# --------------------------------------------------

module "iam" {
  source = "../../modules/iam"

  project_name = var.project_name
  github_repo  = var.github_repo
}


# --------------------------------------------------
# BUDGET
# --------------------------------------------------

module "budget" {
  source = "../../modules/budget"

  project_name = var.project_name
  alert_email  = var.alert_email
  budget_limit = var.budget_limit
}
