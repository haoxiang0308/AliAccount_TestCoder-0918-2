import kotlinx.coroutines.*
import java.io.File
import java.util.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI

// 示例协程网络请求代码
suspend fun performNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        // 使用Java的HttpClient发起真实网络请求
        val client = HttpClient.newHttpClient()
        val request = HttpRequest.newBuilder()
            .uri(URI.create("https://httpbin.org/get"))
            .timeout(java.time.Duration.ofSeconds(10))
            .build()
        
        try {
            val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
            "网络请求结果: ${response.statusCode()}\n响应内容: ${response.body()}"
        } catch (e: Exception) {
            "网络请求失败: ${e.message}"
        }
    }
}

fun main() = runBlocking {
    val result = performNetworkRequest()
    println(result)
    
    // 生成随机文件名
    val randomFileName = "output_${UUID.randomUUID()}.kt"
    val outputFile = File(randomFileName)
    
    // 将结果保存到随机命名的.kt文件
    outputFile.writeText("// 网络请求结果\nval result = \"\"\"$result\"\"\"\n")
    
    println("结果已保存到: $randomFileName")
}