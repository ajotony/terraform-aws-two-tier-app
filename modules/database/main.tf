resource "aws_db_subnet_group" "main" {
  name = "${var.project_name}-db-subnet-group"

  subnet_ids = [
    var.subnet_1_id,
    var.subnet_2_id
  ]

  tags = {
    Name = "${var.project_name}-db-subnet-group"
  }
}

resource "aws_db_instance" "main" {

  identifier = "${var.project_name}-db"

  engine = "mysql"

  engine_version = "8.0.46"

  instance_class = var.instance_class

  allocated_storage = var.allocated_storage

  db_name = var.db_name

  username = var.username

  password = var.password

  db_subnet_group_name = aws_db_subnet_group.main.name

  vpc_security_group_ids = [
    var.security_group_id
  ]

  publicly_accessible = false

  skip_final_snapshot = true

  multi_az = false

  storage_type = "gp3"

  tags = {
    Name = "${var.project_name}-mysql"
  }
}