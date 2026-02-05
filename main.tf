provider "aws" {
  alias  = "mumbai"
  region = "ap-south-1"
}

provider "aws" {
  alias  = "virginia"
  region = "us-east-1"
}

# Key Pair (Use existing key name)
variable "key_name" {
  default = "Terraform"
}

# Security Group for Mumbai
resource "aws_security_group" "sg_mumbai" {
  provider = aws.mumbai
  name     = "mumbai-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Security Group for Virginia
resource "aws_security_group" "sg_virginia" {
  provider = aws.virginia
  name     = "virginia-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# EC2 in Mumbai
resource "aws_instance" "mumbai_ec2" {
  provider = aws.mumbai

  ami           = "ami-019715e0d74f695be" # Amazon Linux (Mumbai)
  instance_type = "t3.micro"
  key_name      = var.key_name

  vpc_security_group_ids = [aws_security_group.sg_mumbai.id]

  tags = {
    Name = "Mumbai-EC2"
  }
}

# EC2 in Virginia
resource "aws_instance" "virginia_ec2" {
  provider = aws.virginia

  ami           = "ami-0b6c6ebed2801a5cb" # Amazon Linux (Virginia)
  instance_type = "t3.micro"
  key_name      = var.key_name

  vpc_security_group_ids = [aws_security_group.sg_virginia.id]

  tags = {
    Name = "Virginia-EC2"
  }
}
