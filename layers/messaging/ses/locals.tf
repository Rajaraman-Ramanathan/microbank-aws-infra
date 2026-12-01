locals {
  common_tags = {
    Project     = "microbank"
    Environment = "prod"
    ManagedBy   = "Terraform"
    Component   = "email"
  }
}
