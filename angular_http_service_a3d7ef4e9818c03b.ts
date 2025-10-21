import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiServiceConfig {
  baseUrl?: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = 'https://api.example.com'; // Default base URL, can be changed

  constructor(private http: HttpClient) {}

  /**
   * GET request
   * @param endpoint The API endpoint to call
   * @param options Optional request options
   * @returns Observable of the response
   */
  get<T>(endpoint: string, options?: { params?: HttpParams | { [param: string]: string | number | boolean }; headers?: HttpHeaders }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url, options);
  }

  /**
   * POST request
   * @param endpoint The API endpoint to call
   * @param body The request body
   * @param options Optional request options
   * @returns Observable of the response
   */
  post<T>(endpoint: string, body: any, options?: { params?: HttpParams | { [param: string]: string | number | boolean }; headers?: HttpHeaders }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.post<T>(url, body, options);
  }

  /**
   * PUT request
   * @param endpoint The API endpoint to call
   * @param body The request body
   * @param options Optional request options
   * @returns Observable of the response
   */
  put<T>(endpoint: string, body: any, options?: { params?: HttpParams | { [param: string]: string | number | boolean }; headers?: HttpHeaders }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.put<T>(url, body, options);
  }

  /**
   * DELETE request
   * @param endpoint The API endpoint to call
   * @param options Optional request options
   * @returns Observable of the response
   */
  delete<T>(endpoint: string, options?: { params?: HttpParams | { [param: string]: string | number | boolean }; headers?: HttpHeaders }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url, options);
  }

  /**
   * Configure the base URL for all requests
   * @param baseUrl The new base URL
   */
  configure(config: ApiServiceConfig) {
    if (config.baseUrl) {
      this.baseUrl = config.baseUrl;
    }
  }
}