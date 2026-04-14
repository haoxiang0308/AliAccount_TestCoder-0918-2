# Recurso Puppet definido para múltiplas instâncias
# Este recurso define um tipo personalizado que pode ser instanciado várias vezes

define app_instance(
  String $ensure           = 'present',
  String $app_name         = $title,
  Integer $port            = 8080,
  String $log_dir          = '/var/log/${app_name}',
  String $data_dir         = '/var/data/${app_name}',
  Optional[String] $owner  = undef,
  Optional[String] $group  = undef,
) {
  # Criar diretórios necessários
  file { $log_dir:
    ensure  => directory,
    owner   => $owner || 'root',
    group   => $group || 'root',
    mode    => '0755',
    recurse => true,
  }

  file { $data_dir:
    ensure  => directory,
    owner   => $owner || 'root',
    group   => $group || 'root',
    mode    => '0755',
    recurse => true,
  }

  # Instalar pacote da aplicação (exemplo genérico)
  package { "app-${app_name}":
    ensure => $ensure,
  }

  # Configurar serviço da aplicação
  service { "app-${app_name}":
    ensure     => running,
    enable     => true,
    hasstatus  => true,
    hasrestart => true,
    require    => Package["app-${app_name}"],
    subscribe  => File[$log_dir, $data_dir],
  }

  # Template de configuração
  file { "/etc/app-${app_name}/config.conf":
    ensure  => file,
    owner   => $owner || 'root',
    group   => $group || 'root',
    mode    => '0644',
    content => template("app/config.conf.erb"),
    notify  => Service["app-${app_name}"],
    require => Package["app-${app_name}"],
  }

  # Regra de firewall para a porta da aplicação
  firewall { "Allow ${app_name} on port ${port}":
    port   => $port,
    proto  => tcp,
    action => accept,
  }
}

# Exemplos de múltiplas instâncias do recurso definido:

# Instância 1: Servidor Web Principal
app_instance { 'web-frontend':
  port    => 80,
  owner   => 'www-data',
  group   => 'www-data',
  log_dir => '/var/log/web-frontend',
}

# Instância 2: API Backend
app_instance { 'api-backend':
  port    => 3000,
  owner   => 'apiuser',
  group   => 'apigroup',
  log_dir => '/var/log/api-backend',
}

# Instância 3: Worker de Processamento
app_instance { 'worker-processor':
  port      => 9000,
  owner     => 'worker',
  group     => 'worker',
  log_dir   => '/var/log/worker-processor',
  data_dir  => '/var/data/worker-processor',
}

# Instância 4: Serviço de Cache
app_instance { 'cache-service':
  port    => 6379,
  owner   => 'redis',
  group   => 'redis',
  log_dir => '/var/log/cache-service',
}
