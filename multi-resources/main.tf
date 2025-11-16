terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.12.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

locals {
  project = "project"
}

resource "aws_vpc" "my_vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    name = "${local.project}-vpc"
  }
}

#creating 2 subnets
resource "aws_subnet" "subnet" {
  vpc_id     = aws_vpc.my_vpc.id
  cidr_block = "10.0.${count.index}.0/24"
  count      = 2

  tags = {
    name = "${local.project}-subnet-${count.index}"
  }
}

#4 ec2 instances
resource "aws_instance" "main" {
  #ami           = var.ec2[count.index].ami
  #instance_type = var.ec2[count.index].instance_type
  #count = length(var.ec2)

  for_each      = var.ec2_map
  ami           = each.value.ami
  instance_type = each.value.instance_type

  #subnet_id = element(aws_subnet.subnet[*].id, count.index % length(aws_subnet.subnet))
  subnet_id = element(aws_subnet.subnet[*].id, index(keys(var.ec2_map), each.key) % length(aws_subnet.subnet))

  tags = {
    name = "${local.project}-instance-${each.key}"
  }
}
