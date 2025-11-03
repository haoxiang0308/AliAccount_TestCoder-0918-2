# Puppet manifest to install Apache web server
class apache_install {
  package { 'apache2':
    ensure => installed,
    name   => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      'Suse'   => 'apache2',
      default  => 'apache2',
    },
  }

  service { 'apache2':
    ensure  => running,
    name    => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      'Suse'   => 'apache2',
      default  => 'apache2',
    },
    enable  => true,
    require => Package['apache2'],
  }

  # Basic configuration file
  file { '/etc/apache2/apache2.conf':
    ensure  => file,
    content => "# Basic Apache configuration\nServerRoot /etc/apache2\n\n# Server-pool management\nInclude /etc/apache2/mods-enabled/*.load\nInclude /etc/apache2/mods-enabled/*.conf\n\n# Config files\nInclude /etc/apache2/conf-enabled/*.conf\n\n# Virtual host configurations\nInclude /etc/apache2/sites-enabled/*.conf\n",
    require => Package['apache2'],
    notify  => Service['apache2'],
  }
}

# Apply the class
include apache_install