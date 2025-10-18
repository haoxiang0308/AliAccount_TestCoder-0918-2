import kotlinx.coroutines.*
import java.io.File
import kotlin.random.Random
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.time.Duration

// 使用Kotlin协程发起网络请求的示例
class NetworkRequestWithCoroutines {
    
    // 模拟发起网络请求的函数
    suspend fun performNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
        delay(1000) // 模拟网络延迟
        
        // 在实际应用中，这里会是真实的网络请求
        // 例如使用HttpClient, OkHttp或其他网络库
        """{
  "url": "$url",
  "status": 200,
  "data": {
    "id": 1,
    "name": "Sample Data",
    "timestamp": "${System.currentTimeMillis()}"
  }
}"""
    }
    
    // 生成随机文件名
    private fun generateRandomFileName(): String {
        val chars = "abcdefghijklmnopqrstuvwxyz0123456789"
        val fileName = StringBuilder()
        
        for (i in 0 until 10) {
            fileName.append(chars[Random.nextInt(chars.length)])
        }
        
        return "${fileName}.kt"
    }
    
    // 将网络请求结果保存到随机命名的.kt文件
    suspend fun saveNetworkResultToFile(url: String) {
        try {
            println("正在发起网络请求到: $url")
            val response = performNetworkRequest(url)
            
            val randomFileName = generateRandomFileName()
            val filePath = "/workspace/$randomFileName"
            
            // 创建包含响应数据的Kotlin代码
            val fileContent = """|// Generated file with network response at ${System.currentTimeMillis()}
                                 |
                                 |fun getNetworkResponse(): String {
                                 |    return ${"\"\"\"$response\"\"\"".replace("\n", "\n    ")}
                                 |}
                                 |
                                 |suspend fun main() {
                                 |    println("网络响应数据:")
                                 |    println(getNetworkResponse())
                                 |}""".trimMargin()
            
            // 保存到随机命名的.kt文件
            withContext(Dispatchers.IO) {
                File(filePath).writeText(fileContent)
            }
            
            println("网络请求完成！响应已保存到文件: $randomFileName")
        } catch (e: Exception) {
            println("发生错误: ${e.message}")
        }
    }
}

// 主函数演示协程的使用
fun main() = runBlocking {
    val networkClient = NetworkRequestWithCoroutines()
    
    // 使用协程发起多个网络请求
    val requests = listOf(
        "https://api.example.com/data/1",
        "https://api.example.com/data/2",
        "https://api.example.com/data/3"
    )
    
    // 并发执行多个网络请求
    val jobs = requests.map { url ->
        launch {
            networkClient.saveNetworkResultToFile(url)
        }
    }
    
    // 等待所有请求完成
    jobs.forEach { it.join() }
    
    println("所有网络请求已完成！")
}