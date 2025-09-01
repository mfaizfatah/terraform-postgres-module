provider "null" {}

locals {
  sudo = var.sudo ? "sudo " : ""
}

resource "null_resource" "provision_postgres" {
  triggers = {
    host      = var.host
    version   = var.postgres_version
    db_name   = var.db_name
    username  = var.username
    port      = var.port
  }

  connection {
    type        = "ssh"
    host        = var.host
    user        = var.user
    private_key = var.private_key
    port        = var.ssh_port
    timeout     = "2m"
  }

  provisioner "remote-exec" {
    inline = [
      "${local.sudo}apt-get update -y",
      "${local.sudo}apt-get install -y curl gnupg lsb-release",
      "echo "deb http://apt.postgresql.org/pub/repos/apt $(lsb_release -cs)-pgdg main" | ${local.sudo}tee /etc/apt/sources.list.d/pgdg.list",
      "curl -fsSL https://www.postgresql.org/media/keys/ACCC4CF8.asc | ${local.sudo}gpg --dearmor -o /etc/apt/trusted.gpg.d/postgresql.gpg",
      "${local.sudo}apt-get update -y",
      "${local.sudo}apt-get install -y postgresql-${var.postgres_version}",
      # listen on 0.0.0.0 and set port
      "${local.sudo}bash -lc 'PGCONF=$(find /etc/postgresql -name postgresql.conf | head -n1); sed -i "s/^#\?port = .*/port = ${var.port}/" $PGCONF; sed -i "s/^#\?listen_addresses = .*/listen_addresses = '\''*'\''/" $PGCONF'",
      # allow md5 from anywhere (adjust firewall/sg di sisi network)
      "${local.sudo}bash -lc 'PGHBA=$(find /etc/postgresql -name pg_hba.conf | head -n1); echo "host all all 0.0.0.0/0 md5" | tee -a $PGHBA'",
      # set password and create db/user
      "${local.sudo}systemctl enable postgresql",
      "${local.sudo}systemctl restart postgresql",
      "${local.sudo}bash -lc "sudo -u postgres psql -tc \"SELECT 1 FROM pg_roles WHERE rolname='${var.username}'\" | grep -q 1 || sudo -u postgres psql -c \"CREATE ROLE \\\"${var.username}\\\" LOGIN PASSWORD \\\"${var.password}\\\";\""",
      "${local.sudo}bash -lc "sudo -u postgres psql -tc \"SELECT 1 FROM pg_database WHERE datname='${var.db_name}'\" | grep -q 1 || sudo -u postgres createdb -O ${var.username} ${var.db_name}"",
    ]
  }
}

output "connection_info" {
  value = {
    host     = var.host
    port     = var.port
    db_name  = var.db_name
    username = var.username
    password = var.password
  }
  sensitive = true
}

output "instance_id" {
  value = "vps:${var.host}:${var.port}"
}
