variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "devops-platform-cluster"
}

variable "vpc_id" {
  description = "Existing VPC ID"
  type        = string
  default     = "vpc-xxxxxxxx"
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for EKS worker nodes"
  type        = list(string)
  default     = ["subnet-aaaaaaa", "subnet-bbbbbbb"]
}
