// This file was generated as part of a user request.
// It defines an Angular component for displaying user profile information.
// Note: This is boilerplate code. A full Angular project requires additional setup (module definitions, HTML templates, etc.).

interface User {
  id: number;
  name: string;
  email: string;
  role: string;
}

// A mock service to simulate data fetching
class UserService {
  getUser(id: number): User {
    // In a real app, this would fetch from an API
    return {
      id: id,
      name: 'John Doe',
      email: 'john.doe@example.com',
      role: 'Admin'
    };
  }
}

// The component class
export class UserProfileComponent {
  user: User | undefined;

  constructor(private userService: UserService) {}

  loadUser(id: number): void {
    this.user = this.userService.getUser(id);
  }

  ngOnInit(): void {
    // Simulate loading user on component initialization
    this.loadUser(1);
  }
}

// Example usage (not part of the standard Angular component definition)
// const service = new UserService();
// const profileComponent = new UserProfileComponent(service);
// profileComponent.ngOnInit();
// console.log(profileComponent.user);