variable "database_server_username" {
  type = string
}

variable "database_server_password" {
  type = string
}

variable "database_name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "vpc_subnet_ids" {
  type = list(string)
}

resource "aws_security_group" "security_group" {
  description = "RDS security group"

  lifecycle {
    create_before_destroy = true
  }

  ingress {
    from_port   = 5432
    protocol    = "tcp"
    to_port     = 5432
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_db_subnet_group" "vpc_subnet_group" {
  name       = "main"
  subnet_ids = var.vpc_subnet_ids
}

resource "aws_db_instance" "database" {
  allocated_storage    = 20
  engine               = "postgres"
  engine_version       = "12.11"
  instance_class       = "db.t2.small"
  name                 = var.database_name
  username             = var.database_server_username
  password             = var.database_server_password
  vpc_security_group_ids = [aws_security_group.security_group.id]
  db_subnet_group_name = aws_db_subnet_group.vpc_subnet_group.id
  storage_encrypted = true

  delete_automated_backups = false # Don't delete automated backups when the instance is deleted,
  # just so we have them if needed, even after the instance is deleted
  backup_window             = "02:00-03:00" # Set backup window to a time when traffic is low
  backup_retention_period   = 35           # Retain backups for 35 days, the maximum supported
  skip_final_snapshot       = false        # Take a final snapshot when the instance is deleted
  final_snapshot_identifier = "final-snapshot-for-index-instance"

  publicly_accessible = true
}

output "rds_endpoint" {
  value = aws_db_instance.database.endpoint
}
