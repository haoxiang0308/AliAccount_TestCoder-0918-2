# Класс Puppet для настройки сети
class network_config {
  # Параметры по умолчанию для интерфейса
  $interface_name = 'eth0',
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4'],
) {
  # Управление файлом конфигурации интерфейса (пример для Debian/Ubuntu)
  file { "/etc/network/interfaces.d/${interface_name}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "
auto ${interface_name}
iface ${interface_name} inet static
    address ${ip_address}
    netmask ${netmask}
    gateway ${gateway}
    dns-nameservers ${dns_servers.join(' ')}
",
    require => Package['linux-base'],
    notify  => Exec['restart_network'],
  }

  # Перезапуск службы сети после изменений
  exec { 'restart_network':
    command     => '/sbin/ifdown ${interface_name} && /sbin/ifup ${interface_name}',
    refreshonly => true,
  }

  # Управление файлом resolv.conf для DNS
  file { '/etc/resolv.conf':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "
nameserver ${dns_servers[0]}
nameserver ${dns_servers[1]}
",
    require => File["/etc/network/interfaces.d/${interface_name}"],
  }
}

# Пример использования класса
# include network_config
# 
# # Или с параметрами
# class { 'network_config':
#   interface_name => 'ens33',
#   ip_address     => '10.0.0.100',
#   netmask        => '255.255.255.0',
#   gateway        => '10.0.0.1',
#   dns_servers    => ['1.1.1.1', '1.0.0.1'],
# }