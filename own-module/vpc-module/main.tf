resource "aws_vpc" "main" {
  cidr_block = var.vpc-config.cidr_block
  tags = {
    name = var.vpc-config.name
  }
}

resource "aws_subnet" "main" {
  vpc_id   = aws_vpc.main.id
  for_each = var.subnet-config

  cidr_block        = each.value.cidr_block
  availability_zone = each.value.az

  tags = {
    name = each.key
  }
}

locals {
  public_subnet = {
    #key={} if public is true in subnet_config
    for key, config in var.subnet-config : key => config if config.public
  }
  private_subnet = {
    #key={} if public is true in subnet_config
    for key, config in var.subnet-config : key => config if !config.public
  }
}

#Internete Gateway, if there is alteast one public subnet
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id
  count  = length(local.public_subnet) > 0 ? 1 : 0

  tags = {
    name = "my-igw"
  }
}

#Routing table
resource "aws_route_table" "main" {
  count  = length(local.public_subnet) > 0 ? 1 : 0
  vpc_id = aws_vpc.main.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main[0].id
  }

  tags = {
    name = "my-rtb"
  }
}

resource "aws_route_table_association" "main" {
  for_each = local.public_subnet #public_subnet={} private_subnet={}

  subnet_id      = aws_subnet.main[each.key].id
  route_table_id = aws_route_table.main[0].id
}
