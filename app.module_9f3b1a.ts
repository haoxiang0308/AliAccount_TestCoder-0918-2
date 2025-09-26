import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { HttpClientModule } from '@angular/common/http'; // Импортируем HttpClientModule

import { AppComponent } from './app.component'; // Предполагаем, что компонент существует
import { DataFetcherService } from './data_fetcher_service_9f3b1a'; // Путь к нашему сервису

@NgModule({
  declarations: [
    AppComponent
  ],
  imports: [
    BrowserModule,
    HttpClientModule // Добавляем в imports
  ],
  providers: [
    DataFetcherService // Регистрируем сервис
  ],
  bootstrap: [AppComponent]
})
export class AppModule { }