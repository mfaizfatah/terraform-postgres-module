terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0"
    }
    null = {
      source  = "hashicorp/null"
      version = ">= 3.2.1"
    }
  }
}

locals {
  is_aws = var.platform == "aws"
  is_gcp = var.platform == "gcp"
  is_vps = var.platform == "vps"
}

module "aws" {
  source = "./modules/aws_rds"
  count  = local.is_aws ? 1 : 0

  # common-ish vars
  db_name                    = var.db_name
  username                   = var.username
  password                   = var.password
  engine_version             = var.aws_engine_version
  instance_class             = var.aws_instance_class
  allocated_storage          = var.aws_allocated_storage
  max_allocated_storage      = var.aws_max_allocated_storage
  storage_type               = var.aws_storage_type
  vpc_security_group_ids     = var.aws_vpc_security_group_ids
  subnet_ids                 = var.aws_subnet_ids
  publicly_accessible        = var.aws_publicly_accessible
  multi_az                   = var.aws_multi_az
  backup_window              = var.aws_backup_window
  maintenance_window         = var.aws_maintenance_window
  deletion_protection        = var.aws_deletion_protection
  skip_final_snapshot        = var.aws_skip_final_snapshot
  backup_retention_period    = var.aws_backup_retention_period
  parameter_group_family     = var.aws_parameter_group_family
  port                       = var.port
  tags                       = var.tags
}

module "gcp" {
  source = "./modules/gcp_cloudsql"
  count  = local.is_gcp ? 1 : 0

  project_id            = var.gcp_project_id
  region                = var.gcp_region
  db_name               = var.db_name
  username              = var.username
  password              = var.password
  database_version      = var.gcp_database_version
  tier                  = var.gcp_tier
  disk_size             = var.gcp_disk_size
  availability_type     = var.gcp_availability_type
  ip_authorized_networks = var.gcp_ip_authorized_networks
  deletion_protection   = var.gcp_deletion_protection
  port                  = var.port
  labels                = var.tags
}

module "vps" {
  source = "./modules/vm_postgres"
  count  = local.is_vps ? 1 : 0

  host              = var.vps_host
  user              = var.vps_user
  private_key       = var.vps_private_key
  ssh_port          = var.vps_ssh_port
  sudo              = var.vps_sudo
  postgres_version  = var.vps_postgres_version
  db_name           = var.db_name
  username          = var.username
  password          = var.password
  port              = var.port
}

output "connection_info" {
  value = local.is_aws ? module.aws[0].connection_info :
          local.is_gcp ? module.gcp[0].connection_info :
          local.is_vps ? module.vps[0].connection_info : null
  sensitive = true
}

output "instance_id" {
  value = local.is_aws ? module.aws[0].instance_id :
          local.is_gcp ? module.gcp[0].instance_id :
          local.is_vps ? module.vps[0].instance_id : null
}
