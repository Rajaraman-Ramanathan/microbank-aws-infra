output "broker_id" {
  value = module.rabbitmq.broker_id
}

output "broker_amqps_endpoint" {
  value = module.rabbitmq.broker_amqps_endpoint
}

output "rabbitmq_secret_arn" {
  value = module.rabbitmq.rabbitmq_secret_arn
}

output "rabbitmq_secret_name" {
  value = module.rabbitmq.rabbitmq_secret_name
}