locals {
  comman_tags = {
    Project  = var.project
    Environment = var.env
    Terraform = true
  } 

  az_name = slice(data.aws_availability_zones.available.names, 0, 2)
}