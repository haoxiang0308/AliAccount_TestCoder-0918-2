import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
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
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile" *ngIf="user">
      <h2>{{ user.name }}'s Profile</h2>
      <div class="profile-info">
        <p><strong>ID:</strong> {{ user.id }}</p>
        <p><strong>Name:</strong> {{ user.name }}</p>
        <p><strong>Email:</strong> <a href="mailto:{{ user.email }}">{{ user.email }}</a></p>
        <p><strong>Phone:</strong> {{ user.phone }}</p>
        <p><strong>Website:</strong> <a href="http://{{ user.website }}" target="_blank">{{ user.website }}</a></p>
        <div *ngIf="user.address" class="address">
          <h3>Address</h3>
          <p>{{ user.address.street }}, {{ user.address.suite }}</p>
          <p>{{ user.address.city }}, {{ user.address.zipcode }}</p>
        </div>
        <div *ngIf="user.company" class="company">
          <h3>Company</h3>
          <p>{{ user.company.name }}</p>
        </div>
      </div>
    </div>
    <div *ngIf="!user" class="no-user">
      <p>No user data available.</p>
    </div>
  `,
  styles: [`
    .user-profile {
      border: 1px solid #ccc;
      border-radius: 8px;
      padding: 20px;
      margin: 10px;
      max-width: 500px;
      font-family: Arial, sans-serif;
    }
    .profile-info p {
      margin: 8px 0;
    }
    .address, .company {
      margin-top: 15px;
      padding-top: 10px;
      border-top: 1px solid #eee;
    }
    h2 {
      color: #333;
      margin-top: 0;
    }
    a {
      color: #007bff;
      text-decoration: none;
    }
    a:hover {
      text-decoration: underline;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: User | undefined;
}