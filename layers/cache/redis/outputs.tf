
output "redis_endpoint" {
  value = module.redis.primary_endpoint_address
}

output "redis_port" {
  value = module.redis.port
}

output "redis_secret_arn" {
  value = module.redis.redis_secret_arn
}

output "redis_secret_name" {
  value = module.redis.redis_secret_name
}
