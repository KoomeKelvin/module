# Webserver Cluster Module

Reusable Terraform module that provisions:
- Security group
- Launch template
- Auto Scaling Group

## Inputs
- cluster_name
- instance_type
- min_size
- max_size
- server_port

## Outputs
- asg_name
- security_group_id

## Usage
Call from root configuration using `module "webserver_cluster"`