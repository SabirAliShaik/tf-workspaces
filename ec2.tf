resource "aws_instance" "web-1" {
  ami                         = var.amis[var.region]
  availability_zone           = var.azs[0]
  instance_type               = var.instance_type[terraform.workspace]
  key_name                    = var.key_name
  subnet_id                   = aws_subnet.Subnet-Public-Terraform.id
  vpc_security_group_ids      = [aws_security_group.allow_all.id]
  associate_public_ip_address = true
  tags = {
    Name    = "${terraform.workspace}-ec2"
    Project = "Terraform"
    owner   = "Sabir"
  }

  user_data = <<-EOF
     #!/bin/bash
     	sudo apt-get update
     	sudo apt-get install -y nginx
     	echo "<h1>${terraform.workspace}-Server-1</h1>" | sudo tee /var/www/html/index.html
     	sudo systemctl start nginx
     	sudo systemctl enable nginx
     EOF
}
