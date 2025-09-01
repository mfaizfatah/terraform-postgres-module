variable "project_id" { type = string }
variable "region" { type = string, default = "asia-southeast2" }
variable "db_name" { type = string, default = "appdb" }
variable "username" { type = string, default = "appuser" }
variable "password" { type = string, sensitive = true }
variable "ip_authorized_networks" {
  type    = list(object({ name = string, value = string }))
  default = []
}
