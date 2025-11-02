import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone?: string;
  address?: string;
  bio?: string;
  avatar?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          alt="{{user.firstName}} {{user.lastName}}" 
          class="profile-avatar"
        >
        <div class="profile-basic-info">
          <h2>{{user.firstName}} {{user.lastName}}</h2>
          <p class="profile-email">{{user.email}}</p>
          <p class="profile-phone" *ngIf="user.phone">{{user.phone}}</p>
        </div>
      </div>
      
      <div class="profile-details" *ngIf="user.address || user.bio">
        <div class="profile-section" *ngIf="user.address">
          <h3>Address</h3>
          <p>{{user.address}}</p>
        </div>
        
        <div class="profile-section" *ngIf="user.bio">
          <h3>About</h3>
          <p>{{user.bio}}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .profile-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      margin-right: 20px;
      object-fit: cover;
    }
    
    .profile-basic-info h2 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .profile-email, .profile-phone {
      margin: 5px 0;
      color: #666;
    }
    
    .profile-section {
      margin-top: 15px;
    }
    
    .profile-section h3 {
      margin: 0 0 10px 0;
      color: #444;
      border-bottom: 1px solid #eee;
      padding-bottom: 5px;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}