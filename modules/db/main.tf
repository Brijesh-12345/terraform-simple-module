resource "aws_db_subnet_group" "db_subnet" {
  subnet_ids = var.db_subnets
}

resource "aws_db_instance" "db_instance" {
  engine               = "mysql"
  instance_class       = "db.t3.micro"
  allocated_storage    = 20
  username             = var.username
  password             = var.password
  multi_az             = true
  publicly_accessible  = false
  db_subnet_group_name = aws_db_subnet_group.db_subnet.name
  vpc_security_group_ids = [var.sg_id]
  skip_final_snapshot  = true
}
