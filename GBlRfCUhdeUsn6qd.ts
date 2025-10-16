import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataServiceConfig {
  baseUrl: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl: string = '';

  constructor(private http: HttpClient) {}

  /**
   * Метод для получения данных по HTTP
   * @param endpoint Конечная точка для запроса (например, 'users', 'posts' и т.д.)
   * @returns Observable с данными
   */
  getData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * Метод для отправки данных по HTTP
   * @param endpoint Конечная точка для запроса
   * @param data Данные для отправки
   * @returns Observable с ответом
   */
  postData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<T>(url, data, { headers });
  }

  /**
   * Метод для обновления данных по HTTP
   * @param endpoint Конечная точка для запроса
   * @param data Данные для обновления
   * @returns Observable с ответом
   */
  updateData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<T>(url, data, { headers });
  }

  /**
   * Метод для удаления данных по HTTP
   * @param endpoint Конечная точка для запроса
   * @returns Observable с ответом
   */
  deleteData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }

  /**
   * Установка базового URL для всех запросов
   * @param baseUrl Базовый URL
   */
  setBaseUrl(baseUrl: string): void {
    this.baseUrl = baseUrl;
  }
}