variable "vpc_id" {}
variable "region" {}
variable "private_subnets" { type = list(string) }
variable "route_tables" { type = list(string) }
variable "sg_id" {}
