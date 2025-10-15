# Puppet manifest to install Apache web server

class apache_install {
  package { 'apache2':
    ensure => installed,
    name   => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
  }

  service { 'apache2':
    ensure  => running,
    name    => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
    enable  => true,
    require => Package['apache2'],
  }

  # Basic firewall rule to allow HTTP traffic (adjust as needed)
  # This assumes you have firewall resources available
  # firewall { '100 allow HTTP':
  #   port  => 80,
  #   proto => tcp,
  #   action => accept,
  # }
}

# Apply the class
include apache_install