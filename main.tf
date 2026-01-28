module "vpc" {
  source = "./modules/vpc"
  cidr   = "172.31.0.0/16"
  name   = "prod-vpc"
}

# (Create subnets here or via separate subnet module)

module "bastion" {
  source        = "./modules/bastion"
  ami           = "ami-0b6c6ebed2801a5cb"
  public_subnet = aws_subnet.public_1a.id
  key_name      = "terra-key"
  sg_id         = aws_security_group.app_sg.id
}
