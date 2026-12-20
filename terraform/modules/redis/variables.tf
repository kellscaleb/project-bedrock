variable "project_name" {
  description = "Name of the project associated with Redis resources"
  type        = string
}

variable "cache_cluster_id" {
  description = "Identifier for the Redis cache cluster"
  type        = string
  default     = "bedrock-cart-redis"
}

variable "engine_version" {
  description = "Redis engine version"
  type        = string
  default     = "7.1"
}

variable "node_type" {
  description = "Instance type for the Redis cache node"
  type        = string
  default     = "cache.t3.micro"
}

variable "port" {
  description = "Port used by the Redis cache"
  type        = number
  default     = 6379
}

variable "private_subnet_ids" {
  description = "Private subnet IDs used by the Redis subnet group"
  type        = list(string)
}
