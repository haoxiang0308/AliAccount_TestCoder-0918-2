# Класс Puppet для настройки сети
class network_config {
  # Параметры класса
  $interface = $network_config::interface,
  $ip_address = $network_config::ip_address,
  $netmask = $network_config::netmask,
  $gateway = $network_config::gateway,
) {

  # Управление файлом конфигурации интерфейса
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "
auto ${interface}
iface ${interface} inet static
    address ${ip_address}
    netmask ${netmask}
    gateway ${gateway}
",
    require => Package['linux-base'],
    notify  => Exec['restart networking'],
  }

  # Перезапуск службы сети после изменений
  exec { 'restart networking':
    command     => '/sbin/ifdown ${interface} && /sbin/ifup ${interface}',
    refreshonly => true,
  }
}

# Пример использования класса
# class { 'network_config':
#   interface => 'eth0',
#   ip_address => '192.168.1.10',
#   netmask => '255.255.255.0',
#   gateway => '192.168.1.1',
# }