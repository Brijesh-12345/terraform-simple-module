
variable "project_name" {
  description = "Project name used for tagging"
  type        = string
  default     = "webapp"
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}


variable "ami_id" {
  description = "AMI ID for EC2 instances"
  type        = string
  default     = "ami-0b6c6ebed2801a5cb"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "key_name" {
  description = "SSH key pair name"
  type        = string
  default     = "terra-key"
}

variable "asg_min" {
  description = "ASG minimum size"
  type        = number
  default     = 2
}

variable "asg_max" {
  description = "ASG maximum size"
  type        = number
  default     = 4
}

variable "asg_desired" {
  description = "ASG desired capacity"
  type        = number
  default     = 2
}


variable "db_username" {
  description = "RDS master username"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "RDS master password"
  type        = string
  sensitive   = true
  default     = "P@$$wordseq@123"
}
