provider "aws" {
  region = "us-east-1"
}

module "vpc-module" {
  source = "./vpc-module"

  vpc-config = {
    cidr_block = "10.0.0.0/16"
    name       = "test-vpc"
  }

  subnet-config = {
    public_subnet = {
      cidr_block = "10.0.0.0/24"
      az         = "us-east-1a"
      public     = true
    }

    private_subnet = {
      cidr_block = "10.0.1.0/24"
      az         = "us-east-1b"
    }
  }
}
