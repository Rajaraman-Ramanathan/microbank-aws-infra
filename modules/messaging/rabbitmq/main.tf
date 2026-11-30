
resource "random_password" "admin" {
  length           = 32
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

resource "aws_secretsmanager_secret" "credentials" {
  name        = var.secret_name
  description = "Amazon MQ RabbitMQ administrator credentials"

  tags = var.tags
}

resource "aws_secretsmanager_secret_version" "credentials" {
  secret_id = aws_secretsmanager_secret.credentials.id

  secret_string_wo = jsonencode({
    username = var.username
    password = random_password.admin.result
  })

  secret_string_wo_version = 1
}

resource "aws_mq_broker" "this" {
  broker_name = var.broker_name

  engine_type        = "RabbitMQ"
  engine_version     = var.engine_version
  host_instance_type = var.instance_type

  deployment_mode = "SINGLE_INSTANCE"

  subnet_ids = [
    var.subnet_id
  ]

  security_groups = var.security_group_ids

  publicly_accessible = false

  auto_minor_version_upgrade = true
  apply_immediately          = true

  user {
    username = var.username
    password = random_password.admin.result
  }

  tags = merge(
    var.tags,
    {
      Name = var.broker_name
    }
  )

  depends_on = [
    aws_secretsmanager_secret_version.credentials
  ]
}
