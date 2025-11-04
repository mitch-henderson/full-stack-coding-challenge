terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.39.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"
}

module "rds" {
  source                   = "./rds"
  database_server_username = "cloud-db-user-name"
  database_server_password = "pass123"
  database_name            = "ChallengeDatabase"
  vpc_id                   = "demo-id"
  vpc_subnet_ids           =["1", "2", "3"]
}
