# Region

provider "aws" {
  region = "ap-south-1"

}

# Key Value Pair

resource "aws_key_pair" "my_key_pair" {
  key_name   = "terra-automate-key"
  public_key = file("terra-automate-key.pub")
}

# VPC Default
resource "aws_default_vpc" "default" {

}

# Security Group 

resource "aws_security_group" "my_security_group" {
  name        = "terra-security-group"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_default_vpc.default.id # Interpolation

}

# Inbound and outbound Port Rules 


# nginx install

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.my_security_group.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80

}
# ssh connect
resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.my_security_group.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic" {
  security_group_id = aws_security_group.my_security_group.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

# EC2 Instance

resource aws_instance my_instance {

  for_each = var.instances # 4 Instances for loop me  value each me one by one aati hai 

  ami           = each.value.ami # iterate through each instance and give its ami ki value
  instance_type = each.value.instance_type #

  key_name               = aws_key_pair.my_key_pair.key_name
  vpc_security_group_ids = [aws_security_group.my_security_group.id] # VPC & Security Group

  # Root Storage (EBS)

  root_block_device {
    volume_size = 10
    volume_type = "gp3"
  }

  # Instance Tags

  tags = {
    Name = each.key # instance ka name aayega key instance name hai
    OSFamily = each.value.os_family
  }

}
# resource "aws_ec2_instance_state" "my_instance_state" {

#   instance_id = aws_instance.my_instance.id
  
#   state       = "running"
# }