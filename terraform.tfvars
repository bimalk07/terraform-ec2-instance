# VPC
vpc_cidr = "10.0.0.0/16"
vpc_tenancy = "default"
vpc_name = "bimal-vpc"


# Public subnet
public_subnet_cidr = "10.0.1.0/24"
public_subnet_zone = "us-east-2a"
public_subnet_name = "bimal-public-subnet"


# Private subnet
private_subnet_cidr = "10.0.2.0/24"
private_subnet_zone = "us-east-2b"
private_subnet_name = "bimal-private-subnet"


# Internet gateway
IG_name = "bimal-IGW"


# Public route table
public_routeTab_cidr = "0.0.0.0/0"
public_routeTab_name = "bimal-pub-RT"


# Elastic IP
elastic_domain = "vpc"
elastic_name = "bimal-EIP"


# NAT gateway
NAT_name = "bimal-NAT-GW"


# Private route table
private_routeTab_cidr = "0.0.0.0/0"
private_routeTab_name = "bimal-pvt-RT"


# Instance public subnet
instance_public_ami = "ami-0d1b5a8c13042c939"
instance_public_instanceType = "t3.small"
instance_public_keyName = "bimal-key"
instance_public_ipValue = true
instance_public_name = "bimal-server-1"


# Instance private subnet
instance_private_ami = "ami-0b05d988257befbbe"
instance_private_instanceType = "t3.small"
instance_private_keyName = "bimal-key"
instance_private_ipValue = false
instance_private_name = "bimal-server-2"