// 定义过滤偶数的函数
function filterEvenNumbers(numbers) {
    return numbers.filter(num => num % 2 === 0);
}

// 导出函数，以便在其他地方使用
module.exports = { filterEvenNumbers };