import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataItem {
  id: number;
  name: string;
  description: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private apiUrl = 'https://jsonplaceholder.typicode.com/posts'; // Example API

  constructor(private http: HttpClient) { }

  /**
   * Fetches data from the API
   * @returns Observable containing an array of DataItem
   */
  fetchData(): Observable<DataItem[]> {
    return this.http.get<DataItem[]>(this.apiUrl);
  }

  /**
   * Fetches a single data item by ID
   * @param id The ID of the data item to fetch
   * @returns Observable containing a single DataItem
   */
  fetchDataById(id: number): Observable<DataItem> {
    return this.http.get<DataItem>(`${this.apiUrl}/${id}`);
  }

  /**
   * Posts new data to the API
   * @param data The data to post
   * @returns Observable containing the posted DataItem
   */
  postData(data: Partial<DataItem>): Observable<DataItem> {
    return this.http.post<DataItem>(this.apiUrl, data);
  }

  /**
   * Updates existing data in the API
   * @param id The ID of the data item to update
   * @param data The updated data
   * @returns Observable containing the updated DataItem
   */
  updateData(id: number, data: Partial<DataItem>): Observable<DataItem> {
    return this.http.put<DataItem>(`${this.apiUrl}/${id}`, data);
  }

  /**
   * Deletes data from the API
   * @param id The ID of the data item to delete
   * @returns Observable representing the deletion action
   */
  deleteData(id: number): Observable<void> {
    return this.http.delete<void>(`${this.apiUrl}/${id}`);
  }
}