// Swift 扩展，为 String 类型添加反转方法

extension String {
    /// 返回当前字符串的反转版本
    /// - Returns: 一个字符顺序颠倒的新字符串
    func reversed() -> String {
        return String(self.reversed())
    }
}

// 示例用法
let originalString = "hello, world"
let reversedString = originalString.reversed()

print("Original: $originalString)")
print("Reversed: $reversedString)")
