mutation {
  createUser(input: {
    name: "John Doe"
    email: "john.doe@example.com"
    age: 30
  }) {
    user {
      id
      name
      email
      age
    }
    errors {
      field
      message
    }
  }
}