
variable "broker_name" {
  description = "Amazon MQ broker name"
  type        = string
}

variable "secret_name" {
  description = "Secrets Manager secret name for RabbitMQ credentials"
  type        = string
}

variable "username" {
  description = "RabbitMQ administrator username"
  type        = string
  default     = "microbank_admin"
}

variable "engine_version" {
  description = "RabbitMQ engine version"
  type        = string
  default     = "4.3"
}

variable "instance_type" {
  description = "Amazon MQ broker instance type"
  type        = string
  default     = "mq.m7g.medium"
}

variable "subnet_id" {
  description = "Private subnet ID for the broker"
  type        = string
}

variable "security_group_ids" {
  description = "Security groups attached to the broker"
  type        = list(string)
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}
