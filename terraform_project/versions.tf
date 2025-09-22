terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Отключаем автоматическую загрузку провайдеров
  # provider_installation {
  #   dev_overrides {
  #     "hashicorp/aws" = "/path/to/aws/provider"
  #   }
  #   direct {}
  # }
}