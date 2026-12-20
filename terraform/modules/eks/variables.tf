variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version for the EKS cluster"
  type        = string
  default     = "1.37"
}

variable "private_subnet_ids" {
  description = "Private subnet IDs where EKS will operate"
  type        = list(string)
}

variable "node_group_name" {
  description = "Name of the EKS managed node group"
  type        = string
  default     = "bedrock-nodes"
}

variable "node_instance_type" {
  description = "EC2 instance type for EKS worker nodes"
  type        = string
  default     = "t3.medium"
}

variable "desired_capacity" {
  description = "Desired number of worker nodes"
  type        = number
  default     = 2
}

variable "min_capacity" {
  description = "Minimum number of worker nodes"
  type        = number
  default     = 1
}

variable "max_capacity" {
  description = "Maximum number of worker nodes"
  type        = number
  default     = 3
}

variable "node_disk_size" {
  description = "Root disk size in GiB for each EKS worker node"
  type        = number
  default     = 20
}

variable "node_labels" {
  description = "Kubernetes labels assigned to Project Bedrock worker nodes"
  type        = map(string)

  default = {
    project     = "project-bedrock"
    environment = "production"
    node-group  = "bedrock-nodes"
  }
}
