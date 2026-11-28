variable "project" {
    type = string
}

variable "env" {
    type = string
}


variable "vpc_cidr" {
    default = "10.0.0.0/16"
}

variable "vpc_tag"{
    type = map(string)
    default = {}
}

variable "igw_tag"{
    type = map(string)
    default = {}
}

variable "public_subnet_cidr" {
    type = list(string)
}

variable "public_subnet_tag" {
    type = map(string)
    default={}
}

variable "private_subnet_cidr" {
    type = list(string)
}   

variable "private_subnet_tag" {
    type = map(string)
    default={}
}

variable "database_subnet_cidr" {
    type = list(string)
}

variable "database_subnet_tag" {
    type = map(string)
    default={}
}

variable "eip_tag" {
    type = map(string)
    default={}
}

variable "nat_tag" {
    type = map(string)
    default={}
}

variable "public_route_table_tag" {
    type = map(string)
    default={}
}

variable "private_route_table_tag" {
    type = map(string)
    default={}
}

variable "database_route_table_tag" {
    type = map(string)
    default={}
}

#VPC peering

variable "is_peering_required" {
    type = bool
    default = true
}

variable "vpc_peering_tag" {
    type = map(string)
    default={}
}