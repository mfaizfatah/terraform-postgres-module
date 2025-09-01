variable "project_id" { type = string }
variable "region" { type = string }
variable "db_name" { type = string }
variable "username" { type = string }
variable "password" { type = string, sensitive = true }
variable "database_version" { type = string }
variable "tier" { type = string }
variable "disk_size" { type = number }
variable "availability_type" { type = string }
variable "ip_authorized_networks" {
  type = list(object({ name = string, value = string }))
}
variable "deletion_protection" { type = bool }
variable "port" { type = number }
variable "labels" { type = map(string) }
