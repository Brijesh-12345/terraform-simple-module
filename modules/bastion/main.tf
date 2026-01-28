resource "aws_instance" "bastion_instance" {
  ami           = var.ami
  instance_type = "t2.micro"
  subnet_id     = var.public_subnet
  key_name      = var.key_name

  vpc_security_group_ids = [var.sg_id]

  tags = { Name = "bastion-host" }
}
