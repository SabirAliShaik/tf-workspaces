cidr_block                      = "192.168.0.0/16"
subnet_cidr_block               = "192.168.1.0/24"
rt_cidr_block                   = "0.0.0.0/0"
ingress_from_port               = 0
ingress_to_port                 = 0
ec2_associate_public_ip_address = true
key_name                        = "aws-login"
azs                             = ["us-east-1b", "us-east-1c"]
