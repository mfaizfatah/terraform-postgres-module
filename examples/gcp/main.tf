terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

module "postgres" {
  source   = "../../"
  platform = "gcp"

  db_name  = var.db_name
  username = var.username
  password = var.password

  gcp_project_id         = var.project_id
  gcp_region             = var.region
  gcp_database_version   = "POSTGRES_16"
  gcp_tier               = "db-f1-micro"
  gcp_disk_size          = 20
  gcp_availability_type  = "ZONAL"
  gcp_ip_authorized_networks = var.ip_authorized_networks
  gcp_deletion_protection = true
  port                   = 5432

  tags = {
    env = "dev"
  }
}

output "connection_info" {
  value     = module.postgres.connection_info
  sensitive = true
}
