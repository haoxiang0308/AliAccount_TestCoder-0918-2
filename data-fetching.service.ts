import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataItem {
  id: number;
  name: string;
  // Добавьте другие поля по необходимости
}

@Injectable({
  providedIn: 'root' // Сервис будет предоставлен на уровне корня
})
export class DataFetchingService {

  private apiUrl = 'https://jsonplaceholder.typicode.com/users'; // Пример API

  constructor(private http: HttpClient) { }

  /**
   * Получает список элементов данных
   * @returns Observable, который эмитит массив DataItem
   */
  getData(): Observable<DataItem[]> {
    return this.http.get<DataItem[]>(this.apiUrl);
  }

  /**
   * Получает один элемент данных по ID
   * @param id - ID элемента
   * @returns Observable, который эмитит один DataItem
   */
  getDataById(id: number): Observable<DataItem> {
    const url = `${this.apiUrl}/${id}`;
    return this.http.get<DataItem>(url);
  }
}