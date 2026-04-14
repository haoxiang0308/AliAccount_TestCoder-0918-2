# Recurso Puppet definido para múltiplas instâncias
# Este exemplo cria um tipo definido que pode ser instanciado várias vezes

define webapp_instance(
  String $port,
  String $document_root,
  Optional[String] $server_name = $title,
) {
  package { 'nginx':
    ensure => installed,
  }

  file { $document_root:
    ensure  => directory,
    owner   => 'www-data',
    group   => 'www-data',
    mode    => '0755',
    require => Package['nginx'],
  }

  file { "/etc/nginx/sites-available/${server_name}":
    ensure  => file,
    content => template("webapp/nginx.conf.erb"),
    notify  => Service['nginx'],
    require => Package['nginx'],
  }

  file { "/etc/nginx/sites-enabled/${server_name}":
    ensure => link,
    target => "/etc/nginx/sites-available/${server_name}",
    notify => Service['nginx'],
  }

  service { 'nginx':
    ensure   => running,
    enable   => true,
    hasstatus => true,
  }
}

# Múltiplas instâncias do recurso definido
webapp_instance { 'app1':
  port         => '8080',
  document_root => '/var/www/app1',
  server_name   => 'app1.example.com',
}

webapp_instance { 'app2':
  port         => '8081',
  document_root => '/var/www/app2',
  server_name   => 'app2.example.com',
}

webapp_instance { 'app3':
  port         => '8082',
  document_root => '/var/www/app3',
  server_name   => 'app3.example.com',
}
