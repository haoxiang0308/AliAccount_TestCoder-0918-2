import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import java.util.*

// 使用协程发起网络请求的函数
suspend fun makeNetworkRequest(url: String): String {
    return withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection()
            connection.connect()
            connection.getInputStream().bufferedReader().readText()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
}

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    val fileName = StringBuilder()
    
    for (i in 0 until 10) {
        fileName.append(chars[random.nextInt(chars.length)])
    }
    
    return "${fileName}.$extension"
}

fun main() = runBlocking {
    // 发起网络请求
    val url = "https://httpbin.org/get" // 使用一个测试API
    println("发起网络请求到: $url")
    
    val response = makeNetworkRequest(url)
    println("响应内容: ${response.take(200)}...") // 只显示前200个字符
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName("kt")
    println("生成的随机文件名: $randomFileName")
    
    // 将响应保存到随机命名的.kt文件中
    val file = File("/workspace/$randomFileName")
    file.writeText("// 网络请求响应\nval response = \"\"\"$response\"\"\"")
    
    println("响应已保存到: $file.absolutePath")
}