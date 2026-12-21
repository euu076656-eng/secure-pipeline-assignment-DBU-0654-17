resource "aws_security_group" "secure_sg" {
  name        = "secure-security-group"
  description = "Allow SSH only from trusted IP addresses"

  ingress {
    description = "SSH from trusted IP only"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["203.0.113.10/32"]
  }
}

resource "aws_instance" "secure_server" {
  ami                    = "ami-0c02fb55956c7d316"
  instance_type          = "t2.micro"
  vpc_security_group_ids = [aws_security_group.secure_sg.id]

  tags = {
    Name = "Secure Server"
  }
}