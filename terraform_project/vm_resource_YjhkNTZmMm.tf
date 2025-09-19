resource "aws_instance" "example_vm" {
  # Идентификатор AMI для Amazon Linux 2 в регионе us-east-1
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t2.micro"

  # Теги для идентификации ресурса
  tags = {
    Name = "ExampleVM"
  }
}