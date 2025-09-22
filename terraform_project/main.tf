resource "aws_instance" "example_vm" {
  # Идентификатор AMI для Amazon Linux 2 в регионе us-west-2
  ami           = "ami-06e54d0d476a59ba6"
  instance_type = "t2.micro"

  # Теги для идентификации ресурса
  tags = {
    Name = "ExampleVM"
  }
}