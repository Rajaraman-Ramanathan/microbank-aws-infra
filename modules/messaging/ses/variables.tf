
variable "name" {
  description = "Name prefix for SES-related resources"
  type        = string
}

variable "domain" {
  description = "Verified sending domain"
  type        = string
}

variable "hosted_zone_id" {
  description = "Existing public Route53 hosted zone ID"
  type        = string
}

variable "mail_from_subdomain" {
  description = "Custom MAIL FROM subdomain"
  type        = string
  default     = "mail"
}

variable "aws_region" {
  description = "AWS region where SES is configured"
  type        = string
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}
