resource "aws_db_instance" "postgres" {
  identifier = var.forgejo_db_instance_id

  engine = "postgres"
  engine_version = var.forgejo_db_postgres_version
  instance_class = var.forgejo_db_instance_class
  allocated_storage = var.forgejo_db_storage
  storage_type = "gp3"

  db_name = var.forgejo_db_name
  username = var.forgejo_db_user
  password = var.forgejo_db_password
  port = "5432"

  multi_az = false
  availability_zone = var.availability_zone_1

  publicly_accessible = true
  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.rds.id]

  skip_final_snapshot = false
  deletion_protection = true
}

