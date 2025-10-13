# Класс Puppet для настройки сети
class network_config {
  # Параметры по умолчанию
  $interface = 'eth0',
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
> ) {

  # Ресурс для управления файлом конфигурации интерфейса
  # Этот пример предполагает систему на базе Debian/Ubuntu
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
    notify  => Exec['restart_networking'],
  }

  # Команда для перезапуска службы сети после изменений
  exec { 'restart_networking':
    command     => '/sbin/ifdown ${interface} && /sbin/ifup ${interface}',
    refreshonly => true,
  }
}