variable "cluster_name" {
  description = "Name of the webserver cluster"
  type        = string
}

variable region{
    description = "AWS region where the webserver cluster will be deployed"
    type        = string
    default     = "eu-north-1"
}

variable "instance_type" {
  description = "EC2 instance type for the webserver cluster"
  type        = string
  default     = "t3.micro"
}

variable "max_size" {
  description = "Maximum number of instances in the webserver cluster"
  type        = number
  default     = 3
}

variable "min_size" {
  description = "Minimum number of instances in the webserver cluster"
  type        = number
  default     = 1
}

variable "server_port" {
  description = "Port on which the webserver will listen"
  type        = number
  default     = 80
}