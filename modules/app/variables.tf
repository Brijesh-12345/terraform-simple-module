variable "ami" {}
variable "instance_type" {}
variable "key_name" {}
variable "sg_id" {}
variable "private_subnets" { type = list(string) }
variable "min" {}
variable "max" {}
variable "desired" {}
