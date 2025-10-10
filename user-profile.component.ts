import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  role: string;
  avatarUrl?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-card">
      <img *ngIf="profile.avatarUrl" [src]="profile.avatarUrl" [alt]="profile.name" class="avatar">
      <div class="profile-info">
        <h2>{{ profile.name }}</h2>
        <p><strong>Email:</strong> {{ profile.email }}</p>
        <p><strong>Role:</strong> {{ profile.role }}</p>
      </div>
    </div>
  `,
  styles: [`
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 16px;
      margin: 16px;
      max-width: 400px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
    }
    .profile-info h2 {
      margin-top: 0;
    }
  `]
})
export class UserProfileComponent {
  @Input() profile!: UserProfile;
 // Example usage within the component if not passed via @Input()
 // profile: UserProfile = {
 //   id: 1,
 //   name: 'John Doe',
 //   email: 'john.doe@example.com',
 //   role: 'Admin',
 //   avatarUrl: 'https://example.com/avatar.jpg'
 // };
}