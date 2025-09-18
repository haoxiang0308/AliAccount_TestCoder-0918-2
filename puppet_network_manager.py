#!/usr/bin/env python3
"""
Класс Puppet для настройки сети
"""

import subprocess
import json
import os

class Puppet:
    """
    Класс для управления сетевыми настройками через Puppet
    """
    
    def __init__(self, config_file="network_config.json"):
        """
        Инициализация класса
        
        Args:
            config_file (str): Путь к файлу конфигурации
        """
        self.config_file = config_file
        self.config = {}
        
    def load_config(self):
        """
        Загрузка конфигурации из файла
        """
        if os.path.exists(self.config_file):
            with open(self.config_file, 'r') as f:
                self.config = json.load(f)
        else:
            print(f"Файл конфигурации {self.config_file} не найден")
            
    def save_config(self):
        """
        Сохранение конфигурации в файл
        """
        with open(self.config_file, 'w') as f:
            json.dump(self.config, f, indent=4)
            
    def set_interface_ip(self, interface, ip_address, netmask):
        """
        Установка IP адреса для интерфейса
        
        Args:
            interface (str): Имя сетевого интерфейса
            ip_address (str): IP адрес
            netmask (str): Маска подсети
        """
        if 'interfaces' not in self.config:
            self.config['interfaces'] = {}
            
        self.config['interfaces'][interface] = {
            'ip': ip_address,
            'netmask': netmask
        }
        
    def set_default_gateway(self, gateway):
        """
        Установка шлюза по умолчанию
        
        Args:
            gateway (str): Адрес шлюза по умолчанию
        """
        self.config['gateway'] = gateway
        
    def set_dns_servers(self, dns_servers):
        """
        Установка DNS серверов
        
        Args:
            dns_servers (list): Список DNS серверов
        """
        self.config['dns'] = dns_servers
        
    def apply_config(self):
        """
        Применение конфигурации (симуляция)
        """
        print("Применение сетевой конфигурации:")
        print(json.dumps(self.config, indent=2))
        
        # В реальной реализации здесь будут команды настройки сети
        # Например, использование nmcli, ip, route и других утилит
        
    def get_interface_info(self, interface):
        """
        Получение информации о сетевом интерфейсе
        
        Args:
            interface (str): Имя сетевого интерфейса
            
        Returns:
            dict: Информация об интерфейсе
        """
        try:
            # Получение информации об интерфейсе с помощью ip команды
            result = subprocess.run(['ip', 'addr', 'show', interface], 
                                  capture_output=True, text=True)
            return {'interface': interface, 'output': result.stdout}
        except Exception as e:
            return {'interface': interface, 'error': str(e)}

if __name__ == "__main__":
    # Пример использования класса
    puppet = Puppet("example_network_config.json")
    
    # Настройка интерфейса
    puppet.set_interface_ip("eth0", "192.168.1.100", "255.255.255.0")
    
    # Настройка шлюза
    puppet.set_default_gateway("192.168.1.1")
    
    # Настройка DNS
    puppet.set_dns_servers(["8.8.8.8", "8.8.4.4"])
    
    # Сохранение конфигурации
    puppet.save_config()
    
    # Применение конфигурации
    puppet.apply_config()
    
    # Получение информации об интерфейсе
    info = puppet.get_interface_info("lo")
    print("\nИнформация о loopback интерфейсе:")
    print(info)