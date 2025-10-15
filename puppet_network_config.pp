# Puppet class for network configuration
class puppet_network_config {
  # Define network interface parameters
  $interface = $facts['networking']['primary']
  $ipaddress = $facts['networking']['ip']
  $netmask = $facts['networking']['netmask']
  $gateway = $facts['networking']['default_gateway']

  # Manage network configuration file
  file { '/etc/network/interfaces':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('puppet_network_config/networking.erb'),
    require => Package['net-tools'],
    notify  => Exec['restart-networking'],
  }

  # Install required networking package
  package { 'net-tools':
    ensure => installed,
  }

  # Restart networking service when configuration changes
  exec { 'restart-networking':
    command     => '/sbin/ifdown ${interface} && /sbin/ifup ${interface}',
    refreshonly => true,
  }

  # Manage DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "nameserver 8.8.8.8\nnameserver 8.8.4.4\n",
  }
}

# Example usage of the class
include puppet_network_config