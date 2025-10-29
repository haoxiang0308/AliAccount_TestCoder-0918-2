# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = '192.168.1.100',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['net-tools'],
    notify  => Exec['restart-networking'],
  }

  # Install required packages
  package { 'net-tools':
    ensure => installed,
  }

  # Restart networking service after changes
  exec { 'restart-networking':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp'),
    require => Package['net-tools'],
  }
}

# Alternative implementation for systemd-networkd based systems
class puppet_network_config::systemd_networkd {
  $interface = $facts['networking']['primary'],
  $ip_address = '192.168.1.100',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Create network configuration file for systemd-networkd
  file { "/etc/systemd/network/${interface}.network":
    ensure  => file,
    content => epp('puppet_network_config/systemd_interface.epp'),
    require => Package['systemd'],
    notify  => Service['systemd-networkd'],
  }

  # Ensure systemd-networkd service is running
  service { 'systemd-networkd':
    ensure  => running,
    enable  => true,
  }
}