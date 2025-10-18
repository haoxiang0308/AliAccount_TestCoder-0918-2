# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $network_interface = 'eth0'
  $ip_address = '192.168.1.100'
  $netmask = '255.255.255.0'
  $gateway = '192.168.1.1'
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Configure network interface
  file { "/etc/network/interfaces.d/${network_interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Exec['restart-networking'],
  }

  # Template for network interface configuration
  file { '/etc/network/interfaces.d/interface.erb':
    ensure  => file,
    content => "# Network interface configuration
auto <%= @network_interface %>
iface <%= @network_interface %> inet static
    address <%= @ip_address %>
    netmask <%= @netmask %>
    gateway <%= @gateway %>
    dns-nameservers <%= @dns_servers.join(' ') %>",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Restart networking service after changes
  exec { 'restart-networking':
    command     => '/sbin/ifdown ${network_interface} && /sbin/ifup ${network_interface}',
    refreshonly => true,
  }

  # Install network manager package if needed
  package { 'network-manager':
    ensure => installed,
  }

  # Manage DNS resolution
  file { '/etc/resolv.conf':
    ensure  => file,
    content => "nameserver ${dns_servers[0]}\nnameserver ${dns_servers[1]}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}

# Example usage of the class
# include puppet_network_config