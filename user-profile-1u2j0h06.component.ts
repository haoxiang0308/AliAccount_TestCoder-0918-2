import { Component, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  dateOfBirth: Date;
  address: string;
  avatar: string;
  bio: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-container">
      <div class="profile-header">
        <img [src]="user.avatar" alt="{{user.firstName}} {{user.lastName}}" class="avatar">
        <div class="user-info">
          <h1>{{user.firstName}} {{user.lastName}}</h1>
          <p class="subtitle">{{user.email}}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <strong>Full Name:</strong> {{user.firstName}} {{user.lastName}}
        </div>
        <div class="detail-item">
          <strong>Email:</strong> {{user.email}}
        </div>
        <div class="detail-item">
          <strong>Phone:</strong> {{user.phone}}
        </div>
        <div class="detail-item">
          <strong>Date of Birth:</strong> {{user.dateOfBirth | date}}
        </div>
        <div class="detail-item">
          <strong>Address:</strong> {{user.address}}
        </div>
        <div class="detail-item bio-section">
          <strong>Bio:</strong>
          <p>{{user.bio}}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .user-info h1 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .subtitle {
      margin: 0;
      color: #666;
      font-style: italic;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      padding: 10px 0;
      border-bottom: 1px solid #f0f0f0;
    }
    
    .detail-item strong {
      display: inline-block;
      width: 120px;
      color: #555;
    }
    
    .bio-section p {
      margin: 10px 0 0 0;
      line-height: 1.5;
      color: #444;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    dateOfBirth: new Date(1985, 5, 15),
    address: '123 Main Street, New York, NY 10001',
    avatar: 'https://via.placeholder.com/100x100/007bff/ffffff?text=JD',
    bio: 'Software developer with 10+ years of experience in web development. Passionate about creating user-friendly applications and solving complex problems.'
  };

  constructor() { }

  ngOnInit(): void {
  }
}