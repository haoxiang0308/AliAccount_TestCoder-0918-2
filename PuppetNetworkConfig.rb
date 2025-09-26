# Класс Puppet для настройки сети
class NetworkConfig
  # Атрибуты для хранения конфигурации
  attr_accessor :ip_address, :netmask, :gateway, :dns_servers

  # Конструктор класса
  def initialize(ip_address = nil, netmask = nil, gateway = nil, dns_servers = [])
    @ip_address = ip_address
    @netmask = netmask
    @gateway = gateway
    @dns_servers = dns_servers
  end

  # Метод для отображения текущей конфигурации
  def show_config
    puts "Текущая конфигурация сети:"
    puts "IP Address: #{@ip_address}"
    puts "Netmask: #{@netmask}"
    puts "Gateway: #{@gateway}"
    puts "DNS Servers: #{@dns_servers.join(', ')}"
  end

  # Метод для проверки корректности IP-адреса (упрощённая проверка)
  def self.valid_ip?(ip)
    !!(ip =~ /^(\d{1,3}\.){3}\d{1,3}$/) && ip.split('.').all? { |octet| octet.to_i <= 255 }
  end

  # Метод для применения конфигурации (заглушка)
  def apply_config
    if NetworkConfig.valid_ip?(@ip_address) && NetworkConfig.valid_ip?(@gateway)
      puts "Применение конфигурации сети..."
      # Здесь мог бы быть код для реальной настройки сети
      # Например, через вызов системных команд или взаимодействие с API
      puts "Конфигурация сети применена успешно!"
    else
      puts "Ошибка: Некорректный IP-адрес или шлюз."
    end
  end
end

# Пример использования
if __FILE__ == $0
  # Создание экземпляра класса
  network = NetworkConfig.new("192.168.1.100", "255.255.255.0", "192.168.1.1", ["8.8.8.8", "1.1.1.1"])
  network.show_config
  network.apply_config
end