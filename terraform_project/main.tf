terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

# Create a virtual machine (EC2 instance)
resource "aws_instance" "my_vm" {
  ami           = "ami-0c02fb55956c7d316" # Amazon Linux 2 AMI (HVM) - Kernel 5.10
  instance_type = "t2.micro"

  tags = {
    Name = "MyVirtualMachine"
  }
}