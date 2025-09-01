variable "vps_host" { type = string }
variable "vps_user" { type = string, default = "ubuntu" }
variable "vps_private_key" { type = string, sensitive = true }
variable "vps_ssh_port" { type = number, default = 22 }
variable "vps_postgres_version" { type = number, default = 16 }
variable "db_name" { type = string, default = "appdb" }
variable "username" { type = string, default = "appuser" }
variable "password" { type = string, sensitive = true }
