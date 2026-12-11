terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.75"
    }

    local = {
      source  = "hashicorp/local"
      version = "2.9.0"
    }

    tls = {
      source  = "hashicorp/tls"
      version = "4.4.0"
    }
  }
  backend "s3" {
    bucket       = "project-cicd-manoharmotam"
    key          = "project-cicd.tfstate"
    region       = "us-east-1"
    use_lockfile = true
    encrypt      = true

  }
}

provider "aws" {
  region = "us-east-1"
}