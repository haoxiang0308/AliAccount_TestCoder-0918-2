#!/usr/bin/env ruby

# Crear un hash con información de contacto
contact_info = {
  nombre: "Juan Pérez",
  email: "juan.perez@example.com",
  telefono: "555-1234",
  direccion: "Calle Falsa 123, Ciudad, País"
}

# Generar un nombre de archivo aleatorio
random_filename = "contact_#{rand(1000..9999)}.txt"

# Guardar el hash en el archivo
File.open(random_filename, 'w') do |file|
  file.puts "Información de Contacto:"
  contact_info.each do |key, value|
    file.puts "#{key}: #{value}"
  end
end

puts "Hash guardado en: #{random_filename}"