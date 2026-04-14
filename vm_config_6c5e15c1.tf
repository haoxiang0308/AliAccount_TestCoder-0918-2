# Ресурс виртуальной машины в Terraform (AWS пример)

resource "aws_instance" "vm" {
  ami           = "ami-0c55b159cbfafe1f0" # Amazon Linux 2, регион us-east-1
  instance_type = "t2.micro"

  tags = {
    Name = "terraform-vm"
  }
}
