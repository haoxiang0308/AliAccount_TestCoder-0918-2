import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { HttpClientModule } from '@angular/common/http'; // Импортируем HttpClientModule

import { AppComponent } from './app.component';
import { DataFetchService } from './data-fetch.service'; // Импортируем наш сервис

@NgModule({
  declarations: [
    AppComponent
  ],
  imports: [
    BrowserModule,
    HttpClientModule // Добавляем в imports для использования HttpClient
  ],
  providers: [
    DataFetchService // Регистрируем сервис как провайдер
  ],
  bootstrap: [AppComponent]
})
export class AppModule { }