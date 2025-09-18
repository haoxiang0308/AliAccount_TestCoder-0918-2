# Puppet manifest to install and configure Apache
# File: eI5cZJmzOd.pp

# Install Apache package
package { 'apache2':
  ensure => installed,
}

# Enable and start Apache service
service { 'apache2':
  ensure  => running,
  enable  => true,
  require => Package['apache2'],
}

# Basic Apache configuration
file { '/var/www/html/index.html':
  ensure  => file,
  content => "<html>\n<head>\n<title>Welcome</title>\n</head>\n<body>\n<h1>Apache is running!</h1>\n</body>\n</html>\n",
  require => Package['apache2'],
}