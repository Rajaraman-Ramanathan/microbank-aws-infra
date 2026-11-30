
output "broker_id" {
  value = aws_mq_broker.this.id
}

output "broker_arn" {
  value = aws_mq_broker.this.arn
}

output "broker_name" {
  value = aws_mq_broker.this.broker_name
}

output "broker_amqps_endpoint" {
  value = aws_mq_broker.this.instances[0].endpoints[0]
}

output "rabbitmq_secret_arn" {
  description = "Secrets Manager ARN containing RabbitMQ credentials"
  value       = aws_secretsmanager_secret.credentials.arn
}

output "rabbitmq_secret_name" {
  value = aws_secretsmanager_secret.credentials.name
}
