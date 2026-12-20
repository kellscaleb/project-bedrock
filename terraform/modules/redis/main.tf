resource "aws_elasticache_subnet_group" "redis" {
  name        = "${var.project_name}-redis-subnet-group"
  description = "Private subnet group for Project Bedrock Redis"

  subnet_ids = var.private_subnet_ids

  tags = {
    Name    = "${var.project_name}-redis-subnet-group"
    Project = var.project_name
  }
}

resource "aws_elasticache_cluster" "redis" {
  cluster_id        = var.cache_cluster_id
  engine            = "redis"
  engine_version    = var.engine_version
  node_type         = var.node_type
  num_cache_nodes   = 1
  port              = var.port
  subnet_group_name = aws_elasticache_subnet_group.redis.name

  tags = {
    Name    = var.cache_cluster_id
    Project = var.project_name
  }
}
