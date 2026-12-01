
resource "random_password" "auth_token" {
  length           = 32
  special          = true
  override_special = "!&#$^<>-"
}

resource "aws_elasticache_subnet_group" "this" {
  name        = "${var.name}-subnet-group"
  description = "Private subnet group for ${var.name}"

  subnet_ids = var.private_subnet_ids

  tags = var.tags
}

resource "aws_secretsmanager_secret" "credentials" {
  name        = var.secret_name
  description = "Amazon ElastiCache Redis credentials"

  tags = var.tags
}

resource "aws_secretsmanager_secret_version" "credentials" {
  secret_id = aws_secretsmanager_secret.credentials.id

  secret_string_wo = jsonencode({
    username = "default"
    password = random_password.auth_token.result
  })

  secret_string_wo_version = 1
}

resource "aws_elasticache_replication_group" "this" {
  replication_group_id = var.name
  description          = "Microbank Redis cache"

  engine         = "redis"
  engine_version = var.engine_version
  node_type      = var.node_type
  port           = 6379

  parameter_group_name = var.parameter_group_name

  num_cache_clusters = 1

  automatic_failover_enabled = false
  multi_az_enabled            = false

  subnet_group_name  = aws_elasticache_subnet_group.this.name
  security_group_ids = var.security_group_ids

  at_rest_encryption_enabled = true

  transit_encryption_enabled = true
  auth_token                 = null
  auth_token_wo              = random_password.auth_token.result
  auth_token_wo_version      = 1

  apply_immediately          = true
  auto_minor_version_upgrade = true

  tags = var.tags

  depends_on = [
    aws_secretsmanager_secret_version.credentials
  ]
}
