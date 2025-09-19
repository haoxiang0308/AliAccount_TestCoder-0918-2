# Puppet manifest to install Apache web server
# File name: apache_install.pp

class apache_install {
  # Ensure Apache package is installed
  package { 'apache2':
    ensure => installed,
  }

  # Ensure Apache service is running and enabled at boot
  service { 'apache2':
    ensure     => running,
    enable     => true,
    require    => Package['apache2'],
  }
}

# Apply the apache_install class
include apache_install