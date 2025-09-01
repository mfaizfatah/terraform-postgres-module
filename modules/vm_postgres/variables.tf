variable "host" { type = string }
variable "user" { type = string }
variable "private_key" { type = string, sensitive = true }
variable "ssh_port" { type = number }
variable "sudo" { type = bool }
variable "postgres_version" { type = number }
variable "db_name" { type = string }
variable "username" { type = string }
variable "password" { type = string, sensitive = true }
variable "port" { type = number }
