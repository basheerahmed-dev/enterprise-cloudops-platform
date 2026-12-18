
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region  = var.aws_region
  profile = "cloudops-terraform"

  default_tags {
    tags = {
      Project     = "Enterprise-CloudOps-Platform"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}
