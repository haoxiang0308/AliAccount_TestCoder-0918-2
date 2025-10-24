import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <h2>{{ user?.name || 'User Profile' }}</h2>
        <p class="username">@{{ user?.username }}</p>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>Name:</label>
          <span>{{ user?.name }}</span>
        </div>
        
        <div class="detail-item">
          <label>Email:</label>
          <span>{{ user?.email }}</span>
        </div>
        
        <div class="detail-item">
          <label>Phone:</label>
          <span>{{ user?.phone }}</span>
        </div>
        
        <div class="detail-item">
          <label>Website:</label>
          <span>{{ user?.website }}</span>
        </div>
        
        <div *ngIf="user?.address" class="detail-item">
          <label>Address:</label>
          <div class="address">
            <p>{{ user?.address.street }}, {{ user?.address.suite }}</p>
            <p>{{ user?.address.city }}, {{ user?.address.zipcode }}</p>
          </div>
        </div>
        
        <div *ngIf="user?.company" class="detail-item">
          <label>Company:</label>
          <div class="company">
            <p>{{ user?.company.name }}</p>
            <p>{{ user?.company.catchPhrase }}</p>
            <p>{{ user?.company.bs }}</p>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      background-color: #f9f9f9;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
      padding-bottom: 15px;
      border-bottom: 1px solid #eee;
    }
    
    .profile-header h2 {
      margin: 0;
      color: #333;
    }
    
    .username {
      color: #666;
      font-style: italic;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 10px;
      padding: 8px 0;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item label {
      font-weight: bold;
      width: 120px;
      color: #555;
    }
    
    .detail-item span, .address, .company {
      flex: 1;
      color: #333;
    }
    
    .address p, .company p {
      margin: 3px 0;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: User | undefined;
}