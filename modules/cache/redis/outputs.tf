
output "replication_group_id" {
  value = aws_elasticache_replication_group.this.id
}

output "replication_group_arn" {
  value = aws_elasticache_replication_group.this.arn
}

output "primary_endpoint_address" {
  value = aws_elasticache_replication_group.this.primary_endpoint_address
}

output "port" {
  value = aws_elasticache_replication_group.this.port
}

output "redis_secret_arn" {
  value = aws_secretsmanager_secret.credentials.arn
}

output "redis_secret_name" {
  value = aws_secretsmanager_secret.credentials.name
}
