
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
