terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "postgres" {
  source  = "../../"
  platform = "aws"

  db_name  = var.db_name
  username = var.username
  password = var.password

  aws_engine_version          = "16.3"
  aws_instance_class          = "db.t4g.micro"
  aws_allocated_storage       = 20
  aws_max_allocated_storage   = 100
  aws_storage_type            = "gp3"
  aws_vpc_security_group_ids  = var.aws_vpc_security_group_ids
  aws_subnet_ids              = var.aws_subnet_ids
  aws_publicly_accessible     = false
  aws_multi_az                = false
  aws_deletion_protection     = true
  aws_skip_final_snapshot     = false
  aws_backup_retention_period = 7
  aws_parameter_group_family  = "postgres16"
  port                        = 5432

  tags = {
    env = "dev"
  }
}

output "connection_info" {
  value     = module.postgres.connection_info
  sensitive = true
}
