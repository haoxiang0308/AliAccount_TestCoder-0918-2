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

# Virtual Machine (EC2 Instance) Resource
resource "aws_instance" "vm" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = var.vm_name
  }

  key_name = var.key_pair_name

  vpc_security_group_ids = var.security_group_ids
  subnet_id              = var.subnet_id

  root_block_device {
    volume_size = var.disk_size
    volume_type = "gp3"
  }

  user_data = base64encode(var.user_data_script)

  depends_on = [
    aws_subnet.subnet
  ]
}

# Variables for the VM configuration
variable "aws_region" {
  description = "AWS region for the resources"
  type        = string
  default     = "us-west-2"
}

variable "ami_id" {
  description = "ID of the AMI to use for the VM"
  type        = string
  default     = "ami-0c02fb55956c7d316"  # Amazon Linux 2
}

variable "instance_type" {
  description = "Type of the EC2 instance"
  type        = string
  default     = "t3.micro"
}

variable "vm_name" {
  description = "Name tag for the VM"
  type        = string
  default     = "my-vm-instance"
}

variable "key_pair_name" {
  description = "Name of the key pair for SSH access"
  type        = string
  default     = "my-key-pair"
}

variable "security_group_ids" {
  description = "List of security group IDs for the VM"
  type        = list(string)
  default     = []
}

variable "subnet_id" {
  description = "Subnet ID where the VM will be deployed"
  type        = string
  default     = ""
}

variable "disk_size" {
  description = "Size of the root disk in GB"
  type        = number
  default     = 20
}

variable "user_data_script" {
  description = "User data script to run on instance startup"
  type        = string
  default     = "#!/bin/bash\necho 'Hello, World!' > /home/ec2-user/hello.txt"
}