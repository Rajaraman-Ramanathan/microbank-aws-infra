variable "cluster_name" {
  description = "name of the eks cluster"
  type        = string
  default     = "microbank-prod-cluster"
}

variable "cluster_version" {
  description = "version of the eks cluster"
  type        = string
  default     = "1.35"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}