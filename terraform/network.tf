#----------------------------------------------
# VPC - 
#----------------------------------------------

resource "aws_vpc" "tester-day" {
  instance_tenancy     = "default"
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
  region               = "us-east-1"
  tags                 = local.tags
}

#----------------------------------------------
# Public Subnets in 1a, 1b, 1c
#----------------------------------------------

resource "aws_subnet" "public-subnet-1" {
  vpc_id                  = aws_vpc.tester-day.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true
  tags                    = local.tags
}

resource "aws_subnet" "public-subnet-2" {
  vpc_id                  = aws_vpc.tester-day.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true
  tags                    = local.tags
}

resource "aws_subnet" "public-subnet-3" {
  vpc_id                  = aws_vpc.tester-day.id
  cidr_block              = "10.0.3.0/24"
  availability_zone       = "us-east-1c"
  map_public_ip_on_launch = true
  tags                    = local.tags
}

#----------------------------------------------
# Private Subnets in 1a, 1b, 1c
#----------------------------------------------


resource "aws_subnet" "private-subnet-1" {
  vpc_id            = aws_vpc.tester-day.id
  cidr_block        = "10.0.11.0/24"
  availability_zone = "us-east-1a"
  tags              = local.tags
}

resource "aws_subnet" "private-subnet-2" {
  vpc_id            = aws_vpc.tester-day.id
  cidr_block        = "10.0.21.0/24"
  availability_zone = "us-east-1b"
  tags              = local.tags
}

resource "aws_subnet" "private-subnet-3" {
  vpc_id            = aws_vpc.tester-day.id
  cidr_block        = "10.0.31.0/24"
  availability_zone = "us-east-1c"
  tags              = local.tags
}


resource "aws_internet_gateway" "tester-day" {
  vpc_id = aws_vpc.tester-day.id

  tags = local.tags
}
#----------------------------------------------
# Route Tables and Associations
#----------------------------------------------

resource "aws_route_table" "tester-day" {
  vpc_id = aws_vpc.tester-day.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.tester-day.id
  }
}

resource "aws_route_table_association" "public-rtb" {
  subnet_id      = aws_subnet.public-subnet-1.id
  route_table_id = aws_route_table.tester-day.id
}

