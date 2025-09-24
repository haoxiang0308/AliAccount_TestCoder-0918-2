terraform {
  required_providers {
    # Пример провайдера, замените на нужный вам (например, aws, azure, google)
    # Здесь используется условный "example" провайдер для демонстрации
    example = {
      source = "hashicorp/example"
      version = "~> 1.0"
    }
  }
}

resource "example_instance" "vm" {
  name         = "my-vm-instance"
  instance_type = "t2.micro"
  # Другие параметры, специфичные для провайдера
}