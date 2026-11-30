module "rabbitmq" {
  source = "../../../modules/messaging/rabbitmq"

  broker_name = "microbank-rabbitmq"
  secret_name = "microbank/rabbitmq/admin"

  username = "microbank_admin"

  engine_version = "4.3"
  instance_type  = "mq.m7g.medium"

  subnet_id = data.terraform_remote_state.network.outputs.private_subnet_ids[0]

  security_group_ids = [
    data.terraform_remote_state.network.outputs.amazonmq_sg_id
  ]

  tags = local.common_tags
}