const fs = require('fs');
const { filterEvenNumbers } = require('./filter_even.js');

// 示例数组
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

// 使用函数过滤偶数
const evenNumbers = filterEvenNumbers(numbers);

// 生成随机文件名
const randomFileName = `even_numbers_output_${Math.floor(Math.random() * 10000)}.json`;

// 将结果写入随机命名的文件
fs.writeFileSync(randomFileName, JSON.stringify(evenNumbers, null, 2));

console.log(`Filtered even numbers: ${evenNumbers}`);
console.log(`Results saved to ${randomFileName}`);