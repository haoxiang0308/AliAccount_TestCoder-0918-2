// Serviço Thrift com métodos de RPC
namespace java thrift.service

// Estrutura para representar um usuário
struct User {
  1: i32 id,
  2: string name,
  3: string email,
  4: i32 age
}

// Exceção personalizada
exception NotFoundException {
  1: string message
}

// Serviço Thrift
service UserService {
  
  // Criar novo usuário
  void createUser(
    1: User user
  )
  
  // Obter usuário por ID
  User getUser(
    1: i32 id
  ) throws (1: NotFoundException notFound)
  
  // Atualizar usuário existente
  void updateUser(
    1: User user
  ) throws (1: NotFoundException notFound)
  
  // Deletar usuário
  void deleteUser(
    1: i32 id
  ) throws (1: NotFoundException notFound)
  
  // Listar todos os usuários
  list<User> getAllUsers()
  
  // Buscar usuários por nome
  list<User> findUsersByName(
    1: string name
  )
  
  // Verificar se usuário existe
  bool exists(
    1: i32 id
  )
}