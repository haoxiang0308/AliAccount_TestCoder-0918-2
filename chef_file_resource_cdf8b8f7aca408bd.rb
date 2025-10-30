# Recurso Chef para gestionar archivos
file '/tmp/ejemplo.txt' do
  content 'Este es un archivo de ejemplo gestionado por Chef'
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

# Ejemplo de uso de atributos dinámicos
file '/tmp/configuracion.conf' do
  content lazy { node['mi_aplicacion']['config'] || 'Configuracion por defecto' }
  owner lazy { node['mi_aplicacion']['owner'] || 'root' }
  mode '0644'
  action [:create, :touch]
  backup 5  # Mantiene 5 copias de seguridad
  notifies :restart, 'service[mi_servicio]', :delayed if ::File.exist?('/etc/mi_servicio')
end

# Recurso para eliminar un archivo
file '/tmp/archivo_temporal.txt' do
  action :delete
end