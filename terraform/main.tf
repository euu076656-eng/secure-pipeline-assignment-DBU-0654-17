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
  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name
 
 metadata_options {
    http_tokens = "required"
  }

  ebs_optimized = true
  monitoring    = true

  root_block_device {
    encrypted = true
  }

  tags = {
    Name = "Secure Server"
  }
}
resource "aws_iam_role" "ec2_role" {
  name = "secure-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
  })
}

resource "aws_iam_instance_profile" "ec2_profile" {
  name = "secure-ec2-profile"
  role = aws_iam_role.ec2_role.name
}