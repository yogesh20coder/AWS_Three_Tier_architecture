# 1. Terraform Settings Block
terraform {
  required_version = ">= 1.5.0" # Ensures your team uses a modern Terraform CLI

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"      # Uses AWS Provider version 5.x (the current major version)
    }
  }
}