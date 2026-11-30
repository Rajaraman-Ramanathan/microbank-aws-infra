terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
    
    random = {
      source  = "hashicorp/random"
      version = ">= 3.6, < 4.0"
    }
  }
}