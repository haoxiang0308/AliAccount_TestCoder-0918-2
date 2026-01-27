import { Component, OnInit } from '@angular/core';
import { DataService, DataServiceResult } from './services/data.service';

@Component({
  selector: 'app-root',
  templateUrl: './app.component.html',
  styleUrls: ['./app.component.css']
})
export class AppComponent implements OnInit {
  title = 'http-service-app';
  dataResult: DataServiceResult | null = null;
  loading = false;
  error: string | null = null;

  constructor(private dataService: DataService) {}

  ngOnInit(): void {
    this.fetchData();
  }

  fetchData(): void {
    this.loading = true;
    this.error = null;
    
    this.dataService.getData().subscribe({
      next: (result: DataServiceResult) => {
        this.dataResult = {
          data: result.data,
          timestamp: new Date().toISOString()
        };
        this.loading = false;
        console.log('Данные получены и сохранены:', this.dataResult);
        
        // Сохраняем в localStorage как пример сохранения данных
        localStorage.setItem('fetchedData', JSON.stringify(this.dataResult));
      },
      error: (err: Error) => {
        this.error = err.message;
        this.loading = false;
        console.error('Ошибка при получении данных:', err);
      }
    });
  }
}
