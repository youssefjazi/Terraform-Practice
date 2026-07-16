################################
# Amazon Linux AMI
################################

data "aws_ami" "amazon_linux" {

  most_recent = true

  owners = [
    "amazon"
  ]

  filter {
    name = "name"

    values = [
      "al2023-ami-*-x86_64"
    ]
  }

}



################################
# EC2 Instance
################################

resource "aws_instance" "web_server" {

  ami = data.aws_ami.amazon_linux.id

  instance_type = var.instance_type

  subnet_id = aws_subnet.public.id

  vpc_security_group_ids = [

    aws_security_group.web.id

  ]

  key_name = var.key_name

  associate_public_ip_address = true

  tags = {

    Name = "terraform-flask-server"

  }

}