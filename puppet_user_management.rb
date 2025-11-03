class Puppet
  def initialize
    @users = []
  end

  def create_user(username, password = nil, groups = [])
    # Verifica si el usuario ya existe
    if user_exists?(username)
      puts "El usuario #{username} ya existe."
      return false
    end

    # Crea el comando para añadir el usuario
    cmd = "useradd"
    cmd += " -G #{groups.join(',')}" unless groups.empty?
    cmd += " #{username}"

    result = system(cmd)
    if result
      @users << { name: username, groups: groups }
      puts "Usuario #{username} creado exitosamente."
      return true
    else
      puts "Error al crear el usuario #{username}."
      return false
    end
  end

  def delete_user(username)
    if !user_exists?(username)
      puts "El usuario #{username} no existe."
      return false
    end

    result = system("userdel #{username}")
    if result
      @users.reject! { |user| user[:name] == username }
      puts "Usuario #{username} eliminado exitosamente."
      return true
    else
      puts "Error al eliminar el usuario #{username}."
      return false
    end
  end

  def user_exists?(username)
    system("id #{username} > /dev/null 2>&1")
  end

  def list_users
    # Obtener la lista de usuarios del sistema
    users_output = `cat /etc/passwd | cut -d: -f1`
    users = users_output.split("\n")
    puts "Usuarios del sistema:"
    users.each { |user| puts "- #{user}" }
    users
  end

  def add_user_to_group(username, group)
    if !user_exists?(username)
      puts "El usuario #{username} no existe."
      return false
    end

    result = system("usermod -a -G #{group} #{username}")
    if result
      puts "Usuario #{username} añadido al grupo #{group}."
      return true
    else
      puts "Error al añadir el usuario #{username} al grupo #{group}."
      return false
    end
  end
end

# Ejemplo de uso:
# puppet = Puppet.new
# puppet.create_user("testuser", nil, ["sudo"])
# puppet.list_users
# puppet.delete_user("testuser")