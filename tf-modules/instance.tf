module "ec2-instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "6.1.1"

  name = "single-instance"

  ami                    = "ami-0f918f7e67a3323f0"
  instance_type          = "t2.micro"
  vpc_security_group_ids = [module.vpc.default_security_group_id]
  subnet_id              = module.vpc.public_subnets[0]


  tags = {
    name        = "instance-module"
    Environment = "dev"
  }
}
