
module "rds_postgres" {
  source = "../../modules/database/rds_postgres"

  name = "microbank-postgres"

  db_name         = "microbank"
  master_username = "postgres"

  engine_version = "17.11"
  instance_class = "db.t4g.micro"

  allocated_storage = 20

  db_subnet_ids = data.terraform_remote_state.network.outputs.db_subnet_ids

  security_group_id = data.terraform_remote_state.network.outputs.rds_sg_id

  tags = local.common_tags
}
