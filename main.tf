# Create aws vpc

resource "aws_vpc" "main" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = var.vpc_tenancy    # hardware

  tags = {
    Name = var.vpc_name
  }
}

# create aws public subnet

resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.main.id
  cidr_block = var.public_subnet_cidr
  availability_zone = var.public_subnet_zone

  tags = {
    Name = var.public_subnet_name
  }
}

# create aws private subnet

resource "aws_subnet" "private" {
  vpc_id     = aws_vpc.main.id
  cidr_block = var.private_subnet_cidr
  availability_zone = var.private_subnet_zone

  tags = {
    Name = var.private_subnet_name
  }
}

# create internet gateway

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = var.IG_name
  }
}

# create a public route table

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  #connecting internet gateway
  route {
    cidr_block = var.public_routeTab_cidr        # any IP can access internet
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = {
    Name = var.public_routeTab_name
  }
}

# associate route table with public subnet

resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.public.id        # public subnet
  route_table_id = aws_route_table.public.id
}


# Create elastic ip address

resource "aws_eip" "lb" {
  domain   = var.elastic_domain

  tags = {
    Name= var.elastic_name
  }
}

# Create NAT gateway

resource "aws_nat_gateway" "example" {
  subnet_id     = aws_subnet.public.id        # public subnet
  allocation_id = aws_eip.lb.id

  tags = {
    Name = var.NAT_name
  }
}

# create a private route table

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = var.private_routeTab_cidr        # any IP can access internet
    gateway_id = aws_nat_gateway.example.id
  }

  tags = {
    Name = var.private_routeTab_name
  }
}

# associate route table with public subnet

resource "aws_route_table_association" "b" {
  subnet_id      = aws_subnet.private.id        # private subnet
  route_table_id = aws_route_table.private.id
}


# create instance using public subnet

resource "aws_instance" "public_instance" {
  ami           = var.instance_public_ami        # Replace with ur region ami id
  instance_type = var.instance_public_instanceType
  key_name = var.instance_public_keyName
  subnet_id = aws_subnet.public.id
  associate_public_ip_address = var.instance_public_ipValue
  
  tags = {
    Name = var.instance_public_name
  }
}

# create instance using private subnet

resource "aws_instance" "private_instance" {
  ami           = var.instance_private_ami        # Replace with ur region ami id
  instance_type = var.instance_private_instanceType
  key_name = var.instance_private_keyName
  subnet_id = aws_subnet.private.id
  associate_public_ip_address = var.instance_private_ipValue
  
  tags = {
    Name = var.instance_private_name
  }
}