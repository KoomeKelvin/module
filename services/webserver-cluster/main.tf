provider "aws" {
    region = var.region
}

resource "aws_security_group" "webserver_sg" {
  name        = "${var.cluster_name}-sg"
  description = "Security group for the webserver cluster"

  ingress {
    from_port   = var.server_port
    to_port     = var.server_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    }   
}

resource "aws_launch_template" "webserver_lt" {
  name_prefix   = "${var.cluster_name}-lt-"
  image_id      = "ami-0a0823e4ea064404d" 
  instance_type = var.instance_type

  vpc_security_group_ids = [aws_security_group.webserver_sg.id]

  user_data = base64encode(<<-EOF
              #!/bin/bash
              echo "Hello, World!" > /var/www/html/index.html
              EOF
              )
}

resource "aws_autoscaling_group" "webserver_asg" {
  name                      = "${var.cluster_name}-asg"
  max_size                  = var.max_size
  min_size                  = var.min_size
  desired_capacity          = var.min_size
  vpc_zone_identifier       = data.aws_subnets.default.ids
  launch_template {
    id      = aws_launch_template.webserver_lt.id
    version = "$Latest"
  }
 
  health_check_type         = "EC2"
  health_check_grace_period = 300
}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}