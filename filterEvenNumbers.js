/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 返回包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('输入必须是数组');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number') {
            throw new Error('数组元素必须是数字');
        }
        return num % 2 === 0;
    });
}

/**
 * 生成随机文件名
 * @returns {string} - 随机文件名
 */
function generateRandomFileName() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + '.json';
}

/**
 * 将过滤后的偶数数组保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} outputDir - 输出目录，默认为当前目录
 * @returns {string} - 返回生成的文件名
 */
function filterAndSaveEvenNumbers(arr, outputDir = './') {
    const evenNumbers = filterEvenNumbers(arr);
    const fileName = generateRandomFileName();
    const filePath = outputDir + fileName;
    
    // 使用Node.js的文件系统模块
    const fs = require('fs');
    
    // 将数组转换为JSON格式并写入文件
    fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
    
    console.log(`偶数数组已保存到文件: ${filePath}`);
    console.log(`过滤结果:`, evenNumbers);
    
    return filePath;
}

// 示例用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('原始数组:', numbers);

// 过滤偶数并保存到随机命名的文件
const savedFileName = filterAndSaveEvenNumbers(numbers);

module.exports = {
    filterEvenNumbers,
    filterAndSaveEvenNumbers,
    generateRandomFileName
};