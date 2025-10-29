import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

// 使用Kotlin协程发起网络请求的示例
class NetworkRequestWithCoroutines {
    
    // 挂起函数，用于发起网络请求
    suspend fun makeNetworkRequest(urlString: String): String = withContext(Dispatchers.IO) {
        val url = URL(urlString)
        val connection = url.openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.connectTimeout = 5000 // 5秒超时
        connection.readTimeout = 5000
        
        try {
            val responseCode = connection.responseCode
            println("Response Code: $responseCode")
            
            val response = StringBuilder()
            BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
                var line: String?
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
            }
            
            response.toString()
        } finally {
            connection.disconnect()
        }
    }
    
    // 使用协程发起多个网络请求
    suspend fun makeMultipleRequests() {
        val urls = listOf(
            "https://httpbin.org/get",
            "https://jsonplaceholder.typicode.com/posts/1",
            "https://api.github.com/users/octocat"
        )
        
        // 并发发起多个请求
        val deferredResults = urls.map { url ->
            async { makeNetworkRequest(url) }
        }
        
        // 等待所有请求完成
        deferredResults.awaitAll().forEachIndexed { index, result ->
            println("Response from URL ${index + 1}: ${result.take(100)}...") // 只打印前100个字符
        }
    }
}

// 主函数演示协程网络请求
fun main() = runBlocking {
    val networkClient = NetworkRequestWithCoroutines()
    
    println("开始发起网络请求...")
    
    // 发起单个请求
    try {
        val result = networkClient.makeNetworkRequest("https://httpbin.org/get")
        println("单个请求结果长度: ${result.length} 字符")
    } catch (e: Exception) {
        println("请求失败: ${e.message}")
    }
    
    println("\n发起多个并发请求...")
    
    // 发起多个并发请求
    try {
        networkClient.makeMultipleRequests()
    } catch (e: Exception) {
        println("请求失败: ${e.message}")
    }
    
    println("\n所有请求完成")
}