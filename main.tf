terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket = "shivanand-terraform-state-2026"
    key    = "dev/terraform.tfstate"
    region = "ap-south-1"
  }
}


provider "aws" {
  region = var.aws_region
}
# ... rest of your code ...

# 1. Create VPC
resource "aws_vpc" "my_lab_vpc" {
  cidr_block = var.vpc_cidr

  tags = {
    Name = "Shivanand-DevOps-VPC"
  }
}

# 2. Create Public Subnet
resource "aws_subnet" "my_public_subnet" {
  vpc_id                  = aws_vpc.my_lab_vpc.id
  cidr_block              = var.subnet_cidr
  map_public_ip_on_launch = true

  tags = {
    Name = "Public-Subnet"
  }
}

# 3. Create Internet Gateway
resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.my_lab_vpc.id

  tags = {
    Name = "My-Internet-Gateway"
  }
}

# 4. Create Route Table
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.my_lab_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.my_igw.id
  }

  tags = {
    Name = "Public-Route-Table"
  }
}

# 5. Associate Route Table with Subnet
resource "aws_route_table_association" "public_subnet_assoc" {
  subnet_id      = aws_subnet.my_public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}

# 7. Create Security Group (The Firewall)
resource "aws_security_group" "my_web_sg" {
  name        = "shivanand-web-sg"
  description = "Allow HTTP and SSH"
  vpc_id      = aws_vpc.my_lab_vpc.id

  # Allow HTTP traffic (Web access)
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow SSH (Optional – debugging)
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow all outbound traffic (for updates, downloads)
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
# 8. Create EC2 Instance (The Server)
resource "aws_instance" "my_web_server" {
  ami           = "ami-087d1c9a513324697" # CHECK in your console
  instance_type = var.instance_type
  subnet_id     = aws_subnet.my_public_subnet.id

  vpc_security_group_ids = [aws_security_group.my_web_sg.id]

  user_data = <<-EOF
              #!/bin/bash
              sudo apt update -y
              sudo apt install nginx -y
              sudo systemctl start nginx
              sudo systemctl enable nginx
              echo "<h1>Deployed via Terraform by Shivanand</h1>" | sudo tee /var/www/html/index.html
              EOF

  tags = {
    Name = "Shivanand-Terraform-Web"
  }
}
