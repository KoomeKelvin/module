output "asg_name" {
  value = aws_autoscaling_group.webserver_asg.name
    description = "Name of the Auto Scaling Group for the webserver cluster"
}

output "security_group_id" {
  value = aws_security_group.webserver_sg.id
    description = "ID of the security group for the webserver cluster"
}