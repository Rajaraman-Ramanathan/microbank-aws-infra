
variable "name" {
  description = "ElastiCache replication group identifier"
  type        = string
}

variable "secret_name" {
  description = "Secrets Manager secret name for Redis credentials"
  type        = string
}

variable "engine_version" {
  description = "Redis OSS engine version"
  type        = string
  default     = "7.1"
}

variable "node_type" {
  description = "ElastiCache node instance type"
  type        = string
  default     = "cache.t4g.micro"
}

variable "parameter_group_name" {
  description = "Redis parameter group"
  type        = string
  default     = "default.redis7"
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for the ElastiCache subnet group"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security groups attached to ElastiCache"
  type        = list(string)
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}
