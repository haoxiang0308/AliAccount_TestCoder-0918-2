import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  bio?: string;
  avatarUrl?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-card">
      <img *ngIf="user.avatarUrl" [src]="user.avatarUrl" [alt]="'Avatar for ' + user.name" class="avatar">
      <h2>{{ user.name }}</h2>
      <p class="email">Email: {{ user.email }}</p>
      <p class="bio" *ngIf="user.bio">{{ user.bio }}</p>
    </div>
  `,
  styles: [`
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 16px;
      max-width: 400px;
      margin: 16px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
    }
    .email {
      color: #666;
    }
    .bio {
      font-style: italic;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
 // Optional: Add logic for editing, loading, etc.
}