#!/usr/bin/env python3
"""
Демонстрация возможностей класса PuppetNetworkManager
"""

from simple_puppet_network import PuppetNetworkManager
import json

def demonstrate_features():
    """
    Демонстрация различных возможностей класса
    """
    print("=== Демонстрация класса PuppetNetworkManager ===\n")
    
    # Создание экземпляра класса с другим именем файла конфигурации
    puppet = PuppetNetworkManager("demo_network_config.json")
    
    # 1. Настройка нескольких интерфейсов
    print("1. Настройка сетевых интерфейсов:")
    puppet.set_interface_config("eth0", "192.168.1.10", "255.255.255.0", "192.168.1.1")
    puppet.set_interface_config("wlan0", "10.0.1.100", "255.255.255.0")
    print()
    
    # 2. Настройка DNS
    print("2. Настройка DNS серверов:")
    puppet.set_dns_servers(["8.8.8.8", "8.8.4.4"])
    print()
    
    # 3. Сохранение конфигурации
    print("3. Сохранение конфигурации:")
    puppet.save_config()
    print()
    
    # 4. Применение конфигурации
    print("4. Применение конфигурации:")
    puppet.apply_config()
    
    # 5. Получение копии конфигурации
    print("5. Получение текущей конфигурации:")
    config = puppet.get_config()
    print(json.dumps(config, indent=2, ensure_ascii=False))
    print()
    
    # 6. Удаление интерфейса
    print("6. Удаление интерфейса wlan0:")
    puppet.remove_interface("wlan0")
    print()
    
    # 7. Повторное применение измененной конфигурации
    print("7. Применение измененной конфигурации:")
    puppet.apply_config()
    
    # 8. Сохранение финальной конфигурации
    print("8. Сохранение финальной конфигурации:")
    puppet.save_config()

def load_and_inspect_config():
    """
    Загрузка и анализ существующей конфигурации
    """
    print("\n=== Загрузка и анализ существующей конфигурации ===\n")
    
    # Создание нового экземпляра, который загрузит существующую конфигурацию
    puppet = PuppetNetworkManager("demo_network_config.json")
    
    config = puppet.get_config()
    
    # Анализ конфигурации
    print("Анализ конфигурации:")
    if 'interfaces' in config:
        print(f"  Найдено интерфейсов: {len(config['interfaces'])}")
        for name, settings in config['interfaces'].items():
            print(f"    {name}: {settings['ip']}/{settings['netmask']}")
    
    if 'dns' in config:
        print(f"  DNS серверы: {', '.join(config['dns'])}")
        
    if 'gateway' in config:
        print(f"  Шлюз по умолчанию: {config['gateway']}")

if __name__ == "__main__":
    demonstrate_features()
    load_and_inspect_config()