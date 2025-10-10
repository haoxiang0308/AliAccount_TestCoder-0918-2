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
    <div class="profile-card" *ngIf="profile">
      <img [src]="profile.avatarUrl || 'https://via.placeholder.com/150'" [alt]="profile.name" class="avatar">
      <h2>{{ profile.name }}</h2>
      <p class="email">Email: {{ profile.email }}</p>
      <p class="role">Role: {{ profile.role }}</p>
    </div>
  `,
  styles: [`
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 16px;
      width: 300px;
      text-align: center;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
    }
    .email, .role {
      margin: 8px 0;
      color: #555;
    }
  `]
})
export class UserProfileComponent {
  @Input() profile?: UserProfile;
}