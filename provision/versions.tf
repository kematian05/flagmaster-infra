terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.23.0"
    }

    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "2.71.0"
    }

    tls = {
      source  = "hashicorp/tls"
      version = "4.1.0"
    }
  }

  required_version = ">=1.14.0"
}

provider "aws" {
  region = var.aws_region
}

provider "digitalocean" {}