variable "region" {
  description = "AWS region for main infrastructure"
  type        = string
  default     = "us-east-1"
}

variable "amis" {
  description = "AMIs by region"
  default = {
    us-east-1  = "ami-0360c520857e3138f"
    us-west-1  = "ami-00271c85bf8a52b84"
    ap-south-1 = "ami-02d26659fd82cf299"
  }
}
variable "cidr_block" {} # default type is any - it means it can accept any type (string, number, bool, list, map, object, etc.)
variable "azs" {
  description = "Run the EC2 Instances in these Availability Zones"
  type        = list(string)
}


variable "instance_type" {
  type = map(string)
  default = {
    dev  = "t2.nano"
    uat  = "t2.micro"
    prod = "t2.medium"
  }
}
variable "subnet_cidr_block" {}
variable "rt_cidr_block" {}
variable "key_name" {}
variable "ingress_from_port" {
  description = "Inbound rules for security groups"
  type        = number
}
variable "ingress_to_port" {
  description = "Outbound rules for security groups"
  type        = number
}

variable "ec2_associate_public_ip_address" {
  description = "Do you want to assign public IP address to EC2"
  type        = bool
}
