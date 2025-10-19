const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} [directory='./'] - 保存文件的目录，默认为当前目录
 * @returns {string} - 返回保存文件的路径
 */
function filterEvenNumbersAndSave(array, directory = './') {
  // 过滤偶数
  const evenNumbers = array.filter(num => num % 2 === 0);
  
  // 生成随机文件名
  const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
  const filePath = path.join(directory, randomFileName);
  
  // 将偶数数组转换为JSON并保存到文件
  const jsonData = JSON.stringify(evenNumbers, null, 2);
  fs.writeFileSync(filePath, jsonData);
  
  console.log(`偶数数组已保存到文件: ${filePath}`);
  console.log(`过滤出的偶数: [${evenNumbers.join(', ')}]`);
  
  return filePath;
}

// 示例使用
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const savedFilePath = filterEvenNumbersAndSave(sampleArray);

module.exports = { filterEvenNumbersAndSave };