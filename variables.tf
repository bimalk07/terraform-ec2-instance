# VPC
variable "vpc_cidr" {
  description = "cidr block for VPC"
}
variable "vpc_tenancy" {
  description = "instance tenancy of VPC"
}
variable "vpc_name" {
  description = "name of VPC"
}


# Public subnet
variable "public_subnet_cidr" {
  description = "cidr of public subnet"
}
variable "public_subnet_zone" {
  description = "availability zone of public subnet"
}
variable "public_subnet_name" {
  description = "name of public subnet"
}


# Private subnet
variable "private_subnet_cidr" {
  description = "cidr of private subnet"
}
variable "private_subnet_zone" {
  description = "availability zone of private subnet"
}
variable "private_subnet_name" {
  description = "name of private subnet"
}


# Internet gateway
variable "IG_name" {
  description = "name of Internet gateway"
}


# Public route table
variable "public_routeTab_cidr" {
    description = "cidr of public route table"
}
variable "public_routeTab_name" {
    description = "name of public route table"
}


# Elastic IP
variable "elastic_domain" {
  description = "domain of elastic IP"
}
variable "elastic_name" {
    description = "name of elastic IP"
}


# NAT gateway
variable "NAT_name" {
    description = "name of NAT gateway"
}


# Private route table
variable "private_routeTab_cidr" {
    description = "cidr of public route table"
}
variable "private_routeTab_name" {
    description = "name of public route table"
}


# Instance public subnet
variable "instance_public_ami" {
  description = "AMI of public instance"
}
variable "instance_public_instanceType" {
  description = "instance type of public instance"
}
variable "instance_public_keyName" {
  description = "Key name of public instance"
}
variable "instance_public_ipValue" {
  description = "Public IP value of public instance"
}
variable "instance_public_name" {
  description = "name of public instance"
}


# Instance private subnet
variable "instance_private_ami" {
  description = "AMI of private instance"
}
variable "instance_private_instanceType" {
  description = "instance type of private instance"
}
variable "instance_private_keyName" {
  description = "Key name of private instance"
}
variable "instance_private_ipValue" {
  description = "Public IP value of private instance"
}
variable "instance_private_name" {
  description = "name of private instance"
}
