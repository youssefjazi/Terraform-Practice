################################
# Ubuntu AMI
################################

data "aws_ami" "ubuntu" {
  most_recent = true

  # Canonical is the official owner ID for Ubuntu AMIs
  owners = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

################################
# EC2 Instance
################################

resource "aws_instance" "web_server" {

  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  subnet_id = aws_subnet.public.id
  vpc_security_group_ids = [
    aws_security_group.web.id
  ]

  key_name = var.key_name

  root_block_device {
    volume_size           = 20
    volume_type           = "gp3"
    delete_on_termination = true
  }

  associate_public_ip_address = true

  tags = {
    Name = "Testing-Server"
  }

}