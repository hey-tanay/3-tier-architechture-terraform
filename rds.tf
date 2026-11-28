resource "random_password" "db" {
  count            = var.db_password == null ? 1 : 0
  length           = 24
  special          = true
  override_special = "!#$%^&*()-_=+[]{}<>:?"
}

locals {
  effective_db_password = var.db_password != null ? var.db_password : random_password.db[0].result
}

resource "aws_db_subnet_group" "main" {
  name       = "${var.project_name}-db-subnet-group"
  subnet_ids = [
    aws_subnet.tier["data_a"].id,
    aws_subnet.tier["data_b"].id
  ]

  tags = { Name = "${var.project_name}-db-subnet-group" }
}

resource "aws_db_instance" "main" {
  identifier                 = substr("${var.project_name}-mysql", 0, 63)
  engine                    = "mysql"
  engine_version            = "8.0"
  instance_class            = var.db_instance_class
  allocated_storage         = var.db_allocated_storage
  max_allocated_storage    = var.db_max_allocated_storage
  storage_type              = "gp3"
  storage_encrypted         = true

  db_name  = var.db_name
  username = var.db_username
  password = local.effective_db_password

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.db.id]
  publicly_accessible    = false
  multi_az               = true

  backup_retention_period = 1
  auto_minor_version_upgrade = true
  deletion_protection    = false
  skip_final_snapshot    = true

  tags = { Name = "${var.project_name}-mysql" }
}
