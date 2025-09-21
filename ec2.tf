resource "aws_instance" "web" {
  count         = 2   
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"

  subnet_id              = element(values(aws_subnet.public)[*].id, count.index)
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  tags = {
    Name = "WebServer-${count.index + 1}"
    Env  = var.environment
  }
}
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}
