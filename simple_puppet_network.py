#!/usr/bin/env python3
"""
Упрощенный класс Puppet для настройки сети
"""

import json
import os

class PuppetNetworkManager:
    """
    Упрощенный класс для управления сетевыми настройками
    """
    
    def __init__(self, config_file="network_config.json"):
        """
        Инициализация класса
        
        Args:
            config_file (str): Путь к файлу конфигурации
        """
        self.config_file = config_file
        self.config = {}
        self.load_config()
        
    def load_config(self):
        """
        Загрузка конфигурации из файла
        """
        if os.path.exists(self.config_file):
            try:
                with open(self.config_file, 'r') as f:
                    self.config = json.load(f)
                print(f"Конфигурация загружена из {self.config_file}")
            except Exception as e:
                print(f"Ошибка при загрузке конфигурации: {e}")
                self.config = {}
        else:
            print(f"Файл конфигурации {self.config_file} не найден. Создается новая конфигурация.")
            self.config = {}
            
    def save_config(self):
        """
        Сохранение конфигурации в файл
        """
        try:
            with open(self.config_file, 'w') as f:
                json.dump(self.config, f, indent=4, ensure_ascii=False)
            print(f"Конфигурация сохранена в {self.config_file}")
        except Exception as e:
            print(f"Ошибка при сохранении конфигурации: {e}")
            
    def set_interface_config(self, interface, ip_address, netmask, gateway=None):
        """
        Установка конфигурации для сетевого интерфейса
        
        Args:
            interface (str): Имя сетевого интерфейса
            ip_address (str): IP адрес
            netmask (str): Маска подсети
            gateway (str, optional): Шлюз по умолчанию
        """
        if 'interfaces' not in self.config:
            self.config['interfaces'] = {}
            
        self.config['interfaces'][interface] = {
            'ip': ip_address,
            'netmask': netmask
        }
        
        if gateway:
            self.config['gateway'] = gateway
            
        print(f"Установлена конфигурация для интерфейса {interface}: IP={ip_address}, маска={netmask}")
        
    def set_dns_servers(self, dns_servers):
        """
        Установка DNS серверов
        
        Args:
            dns_servers (list): Список DNS серверов
        """
        self.config['dns'] = dns_servers
        print(f"Установлены DNS серверы: {', '.join(dns_servers)}")
        
    def get_config(self):
        """
        Получение текущей конфигурации
        
        Returns:
            dict: Текущая конфигурация
        """
        return self.config.copy()
        
    def apply_config(self):
        """
        Применение конфигурации (в данной реализации только вывод на экран)
        """
        print("\n--- Применение сетевой конфигурации ---")
        print(json.dumps(self.config, indent=2, ensure_ascii=False))
        print("--- Конец конфигурации ---\n")
        
    def remove_interface(self, interface):
        """
        Удаление интерфейса из конфигурации
        
        Args:
            interface (str): Имя сетевого интерфейса
        """
        if 'interfaces' in self.config and interface in self.config['interfaces']:
            del self.config['interfaces'][interface]
            print(f"Интерфейс {interface} удален из конфигурации")
        else:
            print(f"Интерфейс {interface} не найден в конфигурации")

def main():
    """
    Пример использования класса PuppetNetworkManager
    """
    # Создание экземпляра класса
    puppet = PuppetNetworkManager("example_network_config.json")
    
    # Настройка интерфейсов
    puppet.set_interface_config("eth0", "192.168.1.100", "255.255.255.0", "192.168.1.1")
    puppet.set_interface_config("eth1", "10.0.0.5", "255.255.255.0")
    
    # Настройка DNS
    puppet.set_dns_servers(["8.8.8.8", "8.8.4.4", "1.1.1.1"])
    
    # Сохранение конфигурации
    puppet.save_config()
    
    # Применение конфигурации
    puppet.apply_config()
    
    # Получение и вывод конфигурации
    config = puppet.get_config()
    print("Текущая конфигурация:")
    print(json.dumps(config, indent=2, ensure_ascii=False))

if __name__ == "__main__":
    main()