// Swift 扩展：为 String 类型添加反转方法

extension String {
    /// 返回当前字符串反转后的新字符串。
    /// 例如: "hello".reversedString() 返回 "olleh"
    func reversedString() -> String {
        return String(self.reversed())
    }
}

// 示例用法 (此部分在实际Swift项目中使用时取消注释):
/*
let originalString = "hello, world!"
let reversedString = originalString.reversedString()
print("原始字符串: $originalString)")
print("反转字符串: $reversedString)")
*/