
variable "aws_region" {
  description = "AWS region for deploying the infrastructure"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Name of the CloudOps project"
  type        = string
  default     = "enterprise-cloudops"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "development"
}

variable "instance_type" {
  description = "EC2 instance type for the CloudOps server"
  type        = string
  default     = "c7i-flex.large"
}

variable "root_volume_size" {
  description = "EC2 root EBS volume size in GiB"
  type        = number
  default     = 20
}

variable "root_volume_type" {
  description = "EC2 root EBS volume type"
  type        = string
  default     = "gp3"
}

variable "allowed_jenkins_cidr" {
  description = "Public IP range permitted to access Jenkins"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "Public IP range permitted to access SSH"
  type        = string
}
