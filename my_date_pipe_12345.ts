import { Pipe, PipeTransform } from '@angular/core';

/**
 * A pipe to format a date using the native JavaScript `Date.prototype.toLocaleDateString` method.
 * It accepts optional locale and options parameters for customization.
 */
@Pipe({
  name: 'customDate'
})
export class CustomDatePipe implements PipeTransform {
  /**
   * Transforms the input value into a formatted date string.
   * @param value The input value, expected to be a Date object, a timestamp number, or a date string.
   * @param locale The locale to use for formatting (e.g., 'en-US', 'zh-CN'). Defaults to 'en-US'.
   * @param options Optional formatting options for `toLocaleDateString`.
   * @returns A formatted date string, or the original value if it cannot be converted to a valid date.
   */
  transform(value: any, locale: string = 'en-US', options?: Intl.DateTimeFormatOptions): any {
    // Attempt to create a Date object from the input value.
    const date = new Date(value);

    // Check if the created Date object is valid.
    if (isNaN(date.getTime())) {
      // If the date is invalid, return the original value.
      return value;
    }

    // Format the valid date using the specified locale and options.
    return date.toLocaleDateString(locale, options);
  }
}