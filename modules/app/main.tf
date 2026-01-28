resource "aws_launch_template" "my_app" {
  image_id      = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name

  vpc_security_group_ids = [var.sg_id]
}

resource "aws_autoscaling_group" "asg" {
  min_size         = var.min
  max_size         = var.max
  desired_capacity = var.desired

  vpc_zone_identifier = var.private_subnets

  launch_template {
    id      = aws_launch_template.my_app.id
    version = "$Latest"
  }
}
