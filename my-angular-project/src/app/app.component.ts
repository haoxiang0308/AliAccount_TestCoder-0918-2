import { Component, OnInit } from '@angular/core';
import { DataItem, DataFetchService } from './data-fetch.service'; // Импортируем сервис и интерфейс

@Component({
  selector: 'app-root',
  template: `
    <h1>Данные с сервера:</h1>
    <ul>
      <li *ngFor="let item of data">{{ item.name }}</li>
    </ul>
  `,
  styles: []
})
export class AppComponent implements OnInit {
  title = 'my-angular-project';
  data: DataItem[] = [];

  constructor(private dataFetchService: DataFetchService) {}

  ngOnInit(): void {
    this.dataFetchService.getData().subscribe({
      next: (data) => {
        this.data = data;
        console.log('Данные получены:', this.data);
      },
      error: (err) => {
        console.error('Ошибка при получении данных:', err);
      }
    });
  }
}