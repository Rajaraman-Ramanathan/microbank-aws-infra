variable "cluster_name" {
  description = "name of the eks cluster"
  type        = string
}

variable "cluster_version" {
  description = "version of the eks cluster"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}