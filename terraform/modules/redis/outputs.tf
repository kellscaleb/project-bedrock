output "redis_cluster_id" {
  description = "Identifier of the Redis cache cluster"
  value       = aws_elasticache_cluster.redis.id
}

output "redis_endpoint" {
  description = "Endpoint address of the Redis cluster"
  value       = aws_elasticache_cluster.redis.cache_nodes[0].address
}

output "redis_port" {
  description = "Port used by the Redis cluster"
  value       = aws_elasticache_cluster.redis.port
}

output "redis_engine_version" {
  description = "Actual Redis engine version"
  value       = aws_elasticache_cluster.redis.engine_version_actual
}

output "redis_subnet_group" {
  description = "Name of the Redis subnet group"
  value       = aws_elasticache_subnet_group.redis.name
}
