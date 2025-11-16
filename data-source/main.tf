terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.9.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

data "aws_ami" "name" {
  most_recent = true
  owners      = ["amazon"]
}

#security group
data "aws_security_group" "my_sg" {
  tags = {
    Name = "my_sg"
    env  = "prod"
  }
}

#vpc id
data "aws_vpc" "name" {
  tags = {
    env  = "prod"
    Name = "my_vpc"
  }
}

#az
data "aws_availability_zones" "name" {
  state = "available"
}

#to get account details
data "aws_caller_identity" "name" {

}

resource "aws_instance" "my_ec2" {
  ami           = data.aws_ami.name
  instance_type = "t2.micro"

  tags = {
    Name = "my_ec2"
  }
}
