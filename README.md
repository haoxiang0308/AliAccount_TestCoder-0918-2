# Angular HTTP Service

This project contains an Angular service that uses HttpClient to fetch data via HTTP requests.

## Service File
- `Z6KMeLQCW2.service.ts`: Contains the DataService class with methods for GET, POST, PUT, and DELETE requests.

## Dependencies
To use this service in an Angular application, make sure you have the following dependencies:

- `@angular/core`
- `@angular/common/http`
- `rxjs`

## Usage
The service must be registered in an Angular module or using the `providedIn: 'root'` property as shown in the service file. The HttpClient service needs to be provided by the Angular application as well.