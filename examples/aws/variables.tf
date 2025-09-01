variable "aws_region" { type = string, default = "ap-southeast-1" }
variable "aws_vpc_security_group_ids" { type = list(string) }
variable "aws_subnet_ids" { type = list(string) }
variable "db_name" { type = string, default = "appdb" }
variable "username" { type = string, default = "appuser" }
variable "password" { type = string, sensitive = true }
