data "terraform_remote_state" "security" {
  backend = "local"

  config = {
    path = "../../security/terraform.tfstate"
  }
}