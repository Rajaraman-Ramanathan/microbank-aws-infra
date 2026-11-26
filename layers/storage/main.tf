module "app_bucket" {
  source = "../../modules/storage/s3"

  bucket_name = "microbank-app-prod"

  kms_key_arn = data.terraform_remote_state.security.outputs.kms_key_arn

  versioning_enabled   = true
  enable_bucket_policy = false
  force_destroy        = false

  tags = local.common_tags
}