# Recurso Chef para gestionar archivos
# Este recurso permite crear, actualizar o eliminar archivos en el sistema

file '/etc/myconfig.conf' do
  owner 'root'
  group 'root'
  mode '0644'
  content <<~CONTENT
    # Configuración generada por Chef
    # Archivo de ejemplo para demostrar el recurso file
    
    server_port=8080
    debug_mode=false
    log_level=info
  CONTENT
  action :create
end

# Ejemplo de recurso para eliminar un archivo
file '/tmp/old_file.txt' do
  action :delete
end

# Ejemplo de recurso para crear un directorio
directory '/opt/myapp/config' do
  owner 'myapp'
  group 'myapp'
  mode '0755'
  recursive true
  action :create
end

# Ejemplo de recurso para gestionar un archivo basado en una plantilla
template '/etc/myapp/settings.conf' do
  source 'settings.conf.erb'
  owner 'myapp'
  group 'myapp'
  mode '0644'
  variables(
    port: 8080,
    environment: node['environment']
  )
  action :create
end