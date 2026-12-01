
module "redis" {
  source = "../../../modules/cache/redis"

  name        = "microbank-redis"
  secret_name = "microbank/redis/auth"

  engine_version       = "7.1"
  node_type            = "cache.t4g.micro"
  parameter_group_name = "default.redis7"

  private_subnet_ids = data.terraform_remote_state.network.outputs.private_subnet_ids

  security_group_ids = [
    data.terraform_remote_state.network.outputs.redis_sg_id
  ]

  tags = local.common_tags
}
