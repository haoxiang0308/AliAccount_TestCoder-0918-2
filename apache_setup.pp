# Puppet manifest to install Apache web server

class apache_setup {
  # Define the package resource for Apache
  package { 'apache2':
    ensure => installed,
  }

  # Define the service resource for Apache
  service { 'apache2':
    ensure    => running,
    enable    => true,
    require   => Package['apache2'], # Ensure the package is installed before starting the service
    subscribe => Package['apache2'], # Restart the service if the package is updated
  }

  # Define a basic virtual host file (optional)
  file { '/etc/apache2/sites-available/000-default.conf':
    content => "<VirtualHost *:80>\n    DocumentRoot /var/www/html\n    <Directory /var/www/html>\n        Options Indexes FollowSymLinks\n        AllowOverride None\n        Require all granted\n    </Directory>\n</VirtualHost>\n",
    require => Package['apache2'],
    notify  => Service['apache2'], # Restart the service if the config file changes
  }
}

# Apply the class
include apache_setup