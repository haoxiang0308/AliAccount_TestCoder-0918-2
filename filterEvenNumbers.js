/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 返回包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('输入必须是一个数组');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number') {
            throw new Error('数组中所有元素必须是数字');
        }
        return num % 2 === 0;
    });
}

/**
 * 生成随机文件名
 * @returns {string} - 随机文件名
 */
function generateRandomFileName() {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + '.js';
}

/**
 * 将过滤偶数的函数保存到随机命名的文件中
 * @param {string} dir - 保存目录，默认为当前目录
 */
function saveFilterFunctionToFile(dir = '.') {
    const fs = require('fs');
    const path = require('path');
    
    const randomFileName = generateRandomFileName();
    const filePath = path.join(dir, randomFileName);
    
    const functionCode = `
/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 返回包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('输入必须是一个数组');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number') {
            throw new Error('数组中所有元素必须是数字');
        }
        return num % 2 === 0;
    });
}

// 示例用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers = filterEvenNumbers(numbers);
console.log('原数组:', numbers);
console.log('偶数:', evenNumbers);
`;

    fs.writeFileSync(filePath, functionCode);
    console.log(`函数已保存到文件: ${filePath}`);
    
    return filePath;
}

// 如果直接运行此文件，则保存函数到随机文件
if (require.main === module) {
    saveFilterFunctionToFile('./');
}

module.exports = { filterEvenNumbers, generateRandomFileName, saveFilterFunctionToFile };