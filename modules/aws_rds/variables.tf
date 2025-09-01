variable "db_name" { type = string }
variable "username" { type = string }
variable "password" { type = string, sensitive = true }
variable "engine_version" { type = string }
variable "instance_class" { type = string }
variable "allocated_storage" { type = number }
variable "max_allocated_storage" { type = number }
variable "storage_type" { type = string }
variable "vpc_security_group_ids" { type = list(string) }
variable "subnet_ids" { type = list(string) }
variable "publicly_accessible" { type = bool }
variable "multi_az" { type = bool }
variable "backup_window" { type = string, default = null }
variable "maintenance_window" { type = string, default = null }
variable "deletion_protection" { type = bool }
variable "skip_final_snapshot" { type = bool }
variable "backup_retention_period" { type = number }
variable "parameter_group_family" { type = string }
variable "port" { type = number }
variable "tags" { type = map(string) }
