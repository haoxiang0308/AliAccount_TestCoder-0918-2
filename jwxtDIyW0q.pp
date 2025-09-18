# Puppet manifest to install Apache web server
# File: jwxtDIyW0q.pp

# Ensure Apache package is installed
package { 'apache2':
  ensure => installed,
}

# Ensure Apache service is running and enabled
service { 'apache2':
  ensure     => running,
  enable     => true,
  hasrestart => true,
  hasstatus  => true,
  require    => Package['apache2'],
}