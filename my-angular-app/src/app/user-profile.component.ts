import { Component, OnInit } from '@angular/core';

export interface User {
  id: number;
  name: string;
  email: string;
  avatar?: string; // Optional property
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <img *ngIf="user.avatar" [src]="user.avatar" [alt]="'Avatar of ' + user.name" class="avatar">
      <h1>{{ user.name }}</h1>
      <p>Email: {{ user.email }}</p>
      <!-- Add more user details here as needed -->
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 400px;
      margin: 2rem auto;
      padding: 1rem;
      border: 1px solid #ddd;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      display: block;
      margin: 0 auto 1rem auto;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: User = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatar: 'https://via.placeholder.com/100' // Placeholder image
  };

  constructor() { }

  ngOnInit(): void {
    // Initialization logic can go here
  }
}