variable "platform" {
  description = "Target platform: aws | gcp | vps"
  type        = string
}

variable "db_name" {
  description = "Nama database utama"
  type        = string
  default     = "appdb"
}

variable "username" {
  description = "Username admin DB"
  type        = string
  default     = "appuser"
}

variable "password" {
  description = "Password admin DB"
  type        = string
  sensitive   = true
}

variable "port" {
  description = "Port Postgres"
  type        = number
  default     = 5432
}

variable "tags" {
  description = "Tags/labels umum"
  type        = map(string)
  default     = {}
}

# --- AWS specific ---
variable "aws_engine_version" {
  type        = string
  default     = "16.3"
}

variable "aws_instance_class" {
  type        = string
  default     = "db.t4g.micro"
}

variable "aws_allocated_storage" {
  type        = number
  default     = 20
}

variable "aws_max_allocated_storage" {
  type        = number
  default     = 100
}

variable "aws_storage_type" {
  type        = string
  default     = "gp3"
}

variable "aws_vpc_security_group_ids" {
  type        = list(string)
  default     = []
}

variable "aws_subnet_ids" {
  type        = list(string)
  default     = []
}

variable "aws_publicly_accessible" {
  type        = bool
  default     = false
}

variable "aws_multi_az" {
  type        = bool
  default     = false
}

variable "aws_backup_window" {
  type    = string
  default = null
}

variable "aws_maintenance_window" {
  type    = string
  default = null
}

variable "aws_deletion_protection" {
  type    = bool
  default = true
}

variable "aws_skip_final_snapshot" {
  type    = bool
  default = false
}

variable "aws_backup_retention_period" {
  type    = number
  default = 7
}

variable "aws_parameter_group_family" {
  type    = string
  default = "postgres16"
}

# --- GCP specific ---
variable "gcp_project_id" {
  type    = string
  default = null
}

variable "gcp_region" {
  type    = string
  default = "asia-southeast2"
}

variable "gcp_database_version" {
  type    = string
  default = "POSTGRES_16"
}

variable "gcp_tier" {
  type    = string
  default = "db-f1-micro"
}

variable "gcp_disk_size" {
  type    = number
  default = 20
}

variable "gcp_availability_type" {
  type    = string
  default = "ZONAL"
}

variable "gcp_ip_authorized_networks" {
  type    = list(object({ name = string, value = string }))
  default = []
}

variable "gcp_deletion_protection" {
  type    = bool
  default = true
}

# --- VPS specific ---
variable "vps_host" {
  type    = string
  default = null
}

variable "vps_user" {
  type    = string
  default = "ubuntu"
}

variable "vps_private_key" {
  type      = string
  default   = null
  sensitive = true
}

variable "vps_ssh_port" {
  type    = number
  default = 22
}

variable "vps_sudo" {
  type    = bool
  default = true
}

variable "vps_postgres_version" {
  type    = number
  default = 16
}
