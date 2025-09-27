import { Pipe, PipeTransform } from '@angular/core';

/**
 * A pipe to format a date value using the standard JavaScript `Date.prototype.toLocaleDateString` method.
 * It accepts an optional locale string (e.g., 'en-US', 'zh-CN') and an optional options object
 * to customize the output format.
 */
@Pipe({
  name: 'customDate'
})
export class CustomDatePipe implements PipeTransform {

  /**
   * Transforms the input value into a formatted date string.
   * @param value The input value, expected to be a Date object, a timestamp number, or an ISO date string.
   * @param locale The locale string to use for formatting (e.g., 'en-US'). Defaults to 'en-US'.
   * @param options Optional formatting options (e.g., { year: 'numeric', month: 'long', day: 'numeric' }).
   * @returns A formatted date string, or the original value if it cannot be converted to a valid date.
   */
  transform(value: any, locale: string = 'en-US', options?: Intl.DateTimeFormatOptions): any {
    if (value === null || value === undefined) {
      return value;
    }

    const date = new Date(value);
    if (isNaN(date.getTime())) {
      // If the date is invalid, return the original value
      return value;
    }

    // Default options if none are provided
    const defaultOptions: Intl.DateTimeFormatOptions = {
      year: 'numeric',
      month: 'short',
      day: 'numeric',
    };

    const formattingOptions = options ? { ...defaultOptions, ...options } : defaultOptions;

    try {
      return date.toLocaleDateString(locale, formattingOptions);
    } catch (e) {
      console.error('Error formatting date in CustomDatePipe:', e);
      return value; // Return the original value on error
    }
  }
}
