import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求响应
suspend fun fetchNetworkData(): String {
    delay(1000) // 模拟网络延迟
    return """{"message": "Hello from network request!", "timestamp": "${System.currentTimeMillis()}", "status": "success"}"""
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    // 使用协程发起网络请求
    val response = fetchNetworkData()
    
    // 生成随机文件名
    val randomFileName = "response_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    
    // 将响应内容保存到随机命名的.kt文件中
    file.writeText("// 网络请求结果保存于: ${Date()}\n\nval networkResponse = \"\"\"$response\"\"\"")
    
    println("网络请求完成！响应已保存到文件: $randomFileName")
    println("文件内容预览:")
    println(file.readText())
    
    // 列出当前目录的所有.kt文件
    println("\n当前目录中的.kt文件:")
    File(".").listFiles()?.filter { it.extension == "kt" }?.forEach { println("- ${it.name}") }
}