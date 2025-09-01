resource "aws_db_subnet_group" "this" {
  name       = "pg-subnet-group"
  subnet_ids = var.subnet_ids
  tags       = var.tags
}

resource "aws_db_parameter_group" "this" {
  name        = "pg-params"
  family      = var.parameter_group_family
  description = "Parameter group for PostgreSQL"
  tags        = var.tags
}

resource "aws_db_instance" "this" {
  identifier                 = "pg-main"
  engine                     = "postgres"
  engine_version             = var.engine_version
  instance_class             = var.instance_class
  username                   = var.username
  password                   = var.password
  db_name                    = var.db_name
  port                       = var.port
  allocated_storage          = var.allocated_storage
  max_allocated_storage      = var.max_allocated_storage
  storage_type               = var.storage_type
  db_subnet_group_name       = aws_db_subnet_group.this.name
  vpc_security_group_ids     = var.vpc_security_group_ids
  publicly_accessible        = var.publicly_accessible
  multi_az                   = var.multi_az
  backup_window              = var.backup_window
  maintenance_window         = var.maintenance_window
  deletion_protection        = var.deletion_protection
  skip_final_snapshot        = var.skip_final_snapshot
  backup_retention_period    = var.backup_retention_period
  parameter_group_name       = aws_db_parameter_group.this.name

  apply_immediately          = true

  tags = var.tags
}

output "connection_info" {
  value = {
    host     = aws_db_instance.this.address
    port     = aws_db_instance.this.port
    db_name  = var.db_name
    username = var.username
    password = var.password
  }
  sensitive = true
}

output "instance_id" {
  value = aws_db_instance.this.id
}
