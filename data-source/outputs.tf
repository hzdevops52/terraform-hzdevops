output "aws_ami" {
  value = data.aws_ami.name.id
}

output "aws_vpc" {
  value = data.aws_vpc.name.id
}

output "aws_availability_zones" {
  value = data.aws_availability_zones.name
}

output "aws_caller_identity" {
  value = data.aws_caller_identity.name
}
