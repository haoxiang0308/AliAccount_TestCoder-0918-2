import { Pipe, PipeTransform } from '@angular/core';

/**
 * 自定义管道，用于格式化日期。
 * 注意：此代码需要在 Angular 项目中才能运行。
 * 它演示了管道的结构和逻辑。
 */
@Pipe({
  name: 'customDateFormat'
})
export class CustomDateFormatPipe implements PipeTransform {

  /**
   * 转换输入值为指定格式的日期字符串。
   * @param value 输入的日期值，可以是 Date 对象、时间戳或 ISO 字符串。
   * @param format 日期格式字符串。例如 'yyyy-MM-dd' 或 'dd/MM/yyyy'。
   * @returns 格式化后的日期字符串，如果输入无效则返回 'Invalid Date'。
   */
  transform(value: any, format: string = 'yyyy-MM-dd'): string {
    // 尝试将输入值转换为 Date 对象
    const date = new Date(value);

    // 检查日期是否有效
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 获取年、月、日
    const year = date.getFullYear();
    const month = date.getMonth() + 1; // getMonth() 返回 0-11，需要加1
    const day = date.getDate();

    // 根据格式字符串进行替换
    // 这是一个简化的实现，仅支持 'yyyy', 'MM', 'dd'
    let formattedDate = format;
    formattedDate = formattedDate.replace('yyyy', year.toString());
    formattedDate = formattedDate.replace('MM', month.toString().padStart(2, '0'));
    formattedDate = formattedDate.replace('dd', day.toString().padStart(2, '0'));

    return formattedDate;
  }
}