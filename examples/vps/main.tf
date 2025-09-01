terraform {
  required_version = ">= 1.5.0"
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = ">= 3.2.1"
    }
  }
}

module "postgres" {
  source   = "../../"
  platform = "vps"

  db_name  = var.db_name
  username = var.username
  password = var.password

  vps_host            = var.vps_host
  vps_user            = var.vps_user
  vps_private_key     = var.vps_private_key
  vps_ssh_port        = var.vps_ssh_port
  vps_postgres_version= var.vps_postgres_version
  vps_sudo            = true

  port = 5432
}

output "connection_info" {
  value     = module.postgres.connection_info
  sensitive = true
}
