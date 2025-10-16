# Terraform configuration for a virtual machine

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
  region = var.aws_region
}

# Virtual Machine Resource (AWS EC2 Instance)
resource "aws_instance" "vm" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = var.vm_name
  }
}

# Variables
variable "aws_region" {
  description = "AWS region for the resources"
  type        = string
  default     = "us-west-2"
}

variable "ami_id" {
  description = "AMI ID for the virtual machine"
  type        = string
  default     = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI
}

variable "instance_type" {
  description = "Instance type for the virtual machine"
  type        = string
  default     = "t2.micro"
}

variable "vm_name" {
  description = "Name tag for the virtual machine"
  type        = string
  default     = "terraform-vm"
}

# Output the instance ID and public IP
output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.vm.id
}

output "public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.vm.public_ip
}