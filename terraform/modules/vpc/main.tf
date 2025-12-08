## VPC Module
resource "aws_vpc" "dev_assignment" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name    = "${var.environment}-assignment-vpc"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.dev_assignment.id

  tags = var.tags
}

# 2 public subnets
resource "aws_subnet" "public" {
  count                   = length(var.subnet_cidr_block_public)
  vpc_id                  = aws_vpc.dev_assignment.id
  cidr_block              = var.subnet_cidr_block_public[count.index]
  map_public_ip_on_launch = true
  availability_zone       = data.aws_availability_zones.available.names[count.index]

  tags = {
    Name = "public-${count.index}-${var.environment}"
  }
}

# 2 private subnets
resource "aws_subnet" "private" {
  count             = length(var.subnet_cider_block_private)
  vpc_id            = aws_vpc.dev_assignment.id
  cidr_block        = var.subnet_cider_block_private[count.index]
  availability_zone = data.aws_availability_zones.available.names[count.index]

  tags = var.tags
}

data "aws_availability_zones" "available" {}

# EIP for NAT
resource "aws_eip" "nat" {
  domain = "vpc"

  tags = {
    Name = "nat-eip-${var.environment}"
  }
}

# NAT Gateway in first public subnet
resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public[0].id

  tags = {
    Name = "nat-gw-${var.environment}"
  }
}

# Public route table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.dev_assignment.id

  tags = {
    Name = "public-rt-${var.environment}"
  }
}

resource "aws_route" "public_internet_access" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "public_assoc" {
  count          = length(var.subnet_cidr_block_public)
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

# Private route tables
resource "aws_route_table" "private" {
  count  = 2
  vpc_id = aws_vpc.dev_assignment.id

  tags = {
    Name = "private-rt-${count.index}-${var.environment}"
  }
}

resource "aws_route" "private_nat_route" {
  count                  = 2
  route_table_id         = aws_route_table.private[count.index].id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat.id
}

resource "aws_route_table_association" "private_assoc" {
  count          = length(var.subnet_cider_block_private)
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private[count.index].id
}
