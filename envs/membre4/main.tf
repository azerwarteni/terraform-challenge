terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

variable "membre" {
  type    = string
  default = "membre4"
}

module "vpc" {
  source     = "../../modules/vpc"
  name       = var.membre
  cidr_block = "10.4.0.0/16"
}

module "network" {
  source      = "../../modules/network"
  name        = var.membre
  vpc_id      = module.vpc.vpc_id
  subnet_cidr = "10.4.1.0/24"
}

module "security" {
  source = "../../modules/security"
  name   = var.membre
  vpc_id = module.vpc.vpc_id
}

module "compute" {
  source            = "../../modules/compute"
  name              = var.membre
  subnet_id         = module.network.subnet_id
  security_group_id = module.security.security_group_id
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "ec2_public_ip" {
  value = module.compute.public_ip
}
