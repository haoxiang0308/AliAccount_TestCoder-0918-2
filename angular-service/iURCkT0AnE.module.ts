import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { HttpClientModule } from '@angular/common/http';

import { IURCkT0AnE } from './iURCkT0AnE.service';

@NgModule({
  imports: [
    BrowserModule,
    HttpClientModule
  ],
  providers: [
    IURCkT0AnE
  ]
})
export class ServiceModule { }