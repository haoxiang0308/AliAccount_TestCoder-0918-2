import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 简单的网络请求模拟函数
suspend fun makeNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络请求延迟
        delay(1000)
        // 模拟返回数据
        val responses = listOf(
            "Hello from API",
            "Data retrieved successfully",
            "API response: 200 OK",
            "Sample JSON data: {\"name\": \"test\", \"value\": 123}"
        )
        responses.random()
    }
}

fun generateRandomFileName(): String {
    val random = Random()
    val sb = StringBuilder()
    for (i in 1..10) {
        sb.append(('a'..'z').random())
    }
    return "/workspace/${sb.toString()}.kt"
}

suspend fun main() {
    println("发起网络请求...")
    
    // 发起网络请求
    val result = makeNetworkRequest()
    
    println("收到响应: $result")
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    println("保存到随机文件: $randomFileName")
    
    // 将结果保存到随机命名的.kt文件中
    File(randomFileName).writeText("// 网络请求结果\nval result = \"$result\"\nval timestamp = \"${java.time.LocalDateTime.now()}\"\n")
    
    println("完成！结果已保存到 $randomFileName")
}