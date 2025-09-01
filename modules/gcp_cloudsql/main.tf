resource "google_sql_database_instance" "this" {
  name             = "pg-main"
  project          = var.project_id
  region           = var.region
  database_version = var.database_version
  settings {
    tier              = var.tier
    availability_type = var.availability_type
    disk_size         = var.disk_size
    ip_configuration {
      authorized_networks = [
        for n in var.ip_authorized_networks : {
          name  = n.name
          value = n.value
        }
      ]
      ipv4_enabled = true
    }
    user_labels = var.labels
  }
  deletion_protection = var.deletion_protection
}

resource "google_sql_user" "this" {
  name     = var.username
  password = var.password
  instance = google_sql_database_instance.this.name
  project  = var.project_id
}

resource "google_sql_database" "this" {
  name     = var.db_name
  instance = google_sql_database_instance.this.name
  project  = var.project_id
}

output "connection_info" {
  value = {
    host     = google_sql_database_instance.this.public_ip_address
    port     = var.port
    db_name  = var.db_name
    username = var.username
    password = var.password
  }
  sensitive = true
}

output "instance_id" {
  value = google_sql_database_instance.this.id
}
