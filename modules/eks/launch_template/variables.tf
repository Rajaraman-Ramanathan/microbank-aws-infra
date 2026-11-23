
variable "cluster_name" {
  type = string
}

variable "node_security_group_id" {
  type = string
}

variable "disk_size" {
  description = "Root EBS volume size for EKS worker nodes"
  type        = number
  default     = 50
}

variable "tags" {
  type    = map(string)
  default = {}
}
