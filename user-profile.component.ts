import { Component, Input } from '@angular/core';

export interface User {
  id: number;
  name: string;
  email: string;
  avatar?: string; // Optional profile picture URL
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-card" *ngIf="user">
      <img [src]="user.avatar || 'https://via.placeholder.com/150'" [alt]="'Profile picture of ' + user.name" class="profile-pic">
      <h2>{{ user.name }}</h2>
      <p class="email">{{ user.email }}</p>
      <p class="id">User ID: {{ user.id }}</p>
    </div>
  `,
  styles: [`
    .profile-card {
      max-width: 400px;
      margin: 2rem auto;
      padding: 2rem;
      border: 1px solid #ddd;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      text-align: center;
    }
    .profile-pic {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
    }
    h2 {
      margin: 1rem 0 0.5rem 0;
    }
    .email {
      color: #666;
      font-style: italic;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: User | undefined;
}