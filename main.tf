resource  "aws_vpc" "vpc_terra" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = var.vpc_name
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc_terra.id
  tags = {
    Name = "igw_terra"
  }
}

resource "aws_subnet" "subnet_publica" {
  vpc_id                  = aws_vpc.vpc_terra.id
  cidr_block              = var.subnets_cidr[0]
  availability_zone       = var.availability_zones[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "subnet-public"
  }
}

resource "aws_subnet" "subnet_privada" {
  vpc_id            = aws_vpc.vpc_terra.id
  cidr_block        = var.subnets_cidr[1]
  availability_zone = var.availability_zones[1]

  tags = {
    Name = "subnet-private"
  }
}

resource "aws_route_table" "rt_public" {
  vpc_id = aws_vpc.vpc_terra.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "rt-public"
  }
}

resource "aws_route_table_association" "rta_public" {
  subnet_id      = aws_subnet.subnet_publica.id
  route_table_id = aws_route_table.rt_public.id
}