variable "cluster_name" {
  type = string
}

variable "namespace" {
  type = string
}

variable "service_account" {
  type = string
}

variable "role_name" {
  type = string

  validation {
    condition     = length(var.role_name) >= 1 && length(var.role_name) <= 64
    error_message = "IAM role name must be between 1 and 64 characters."
  }
}

variable "oidc_provider_arn" {
  type = string
}

variable "oidc_provider_url" {
  type = string
}

variable "policy_arns" {
  type    = list(string)
  default = []
}

variable "tags" {
  type    = map(string)
  default = {}
}