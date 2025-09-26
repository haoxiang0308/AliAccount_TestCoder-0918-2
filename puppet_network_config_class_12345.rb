# This file was randomly generated to store the Puppet class for network configuration.

class network_config {
  # Define parameters for the network interface
  $interface = 'eth0',
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']
) {

  # Configure the network interface using the defined parameters
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('network_config/network_interface.erb'),
    require => Package['puppet-agent'],
    notify  => Exec['restart_networking'],
  }

  # Set up DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('network_config/resolv.conf.epp', { 'dns_servers' => $dns_servers }),
    require => File["/etc/network/interfaces.d/${interface}"],
  }

  # Command to restart the networking service after changes
  exec { 'restart_networking':
    command     => '/sbin/ifdown ${interface} && /sbin/ifup ${interface}',
    refreshonly => true,
    require     => File['/etc/resolv.conf'],
  }

  # Ensure the puppet-agent package is installed
  package { 'puppet-agent':
    ensure => installed,
  }
}

# Example usage of the class:
# include network_config
# Or with custom parameters:
# class { 'network_config':
#   ip_address => '10.0.0.100',
#   gateway    => '10.0.0.1',
#   dns_servers => ['1.1.1.1', '1.0.0.1'],
# }