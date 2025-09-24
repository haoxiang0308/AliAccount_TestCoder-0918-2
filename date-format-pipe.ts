import { Pipe, PipeTransform } from '@angular/core';

/**
 * 自定义管道，用于格式化日期。
 * 使用示例: {{ someDate | dateFormat:'yyyy-MM-dd' }}
 */
@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {

  /**
   * 转换日期对象为指定格式的字符串。
   * @param value 输入的日期，可以是 Date 对象、时间戳或 ISO 字符串。
   * @param format 日期格式字符串，例如 'yyyy-MM-dd', 'dd/MM/yyyy', 'MM-dd-yyyy HH:mm:ss'。
   * @returns 格式化后的日期字符串，如果输入无效则返回 'Invalid Date'。
   */
  transform(value: Date | string | number, format: string = 'yyyy-MM-dd'): string {
    // 尝试将输入转换为 Date 对象
    let date: Date;
    if (value instanceof Date) {
      date = value;
    } else if (typeof value === 'string' || typeof value === 'number') {
      date = new Date(value);
    } else {
      return 'Invalid Date';
    }

    // 检查日期是否有效
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 定义日期组件
    const year = date.getFullYear();
    const month = date.getMonth() + 1; // getMonth() 返回 0-11
    const day = date.getDate();
    const hours = date.getHours();
    const minutes = date.getMinutes();
    const seconds = date.getSeconds();

    // 替换格式字符串中的占位符
    return format
      .replace(/yyyy/g, year.toString())
      .replace(/MM/g, month.toString().padStart(2, '0'))
      .replace(/dd/g, day.toString().padStart(2, '0'))
      .replace(/HH/g, hours.toString().padStart(2, '0'))
      .replace(/mm/g, minutes.toString().padStart(2, '0'))
      .replace(/ss/g, seconds.toString().padStart(2, '0'));
  }
}