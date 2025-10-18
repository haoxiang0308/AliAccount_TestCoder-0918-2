import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.system.exitProcess

/**
 * 使用Kotlin协程发起网络请求的示例
 */
class NetworkRequestWithCoroutines {
    
    /**
     * 使用协程发起GET请求
     */
    suspend fun makeNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("User-Agent", "Kotlin App")
            
            val responseCode = connection.responseCode
            println("GET Response Code :: $responseCode")
            
            if (responseCode == HttpURLConnection.HTTP_OK) {
                val reader = BufferedReader(InputStreamReader(connection.inputStream))
                val response = reader.readText()
                reader.close()
                connection.disconnect()
                response
            } else {
                throw Exception("GET request failed with response code: $responseCode")
            }
        } catch (e: Exception) {
            throw Exception("Network request failed: ${e.message}", e)
        }
    }
    
    /**
     * 使用协程发起多个并发请求的示例
     */
    suspend fun makeMultipleRequests() {
        println("发起多个并发网络请求...")
        
        val urls = listOf(
            "https://httpbin.org/get",
            "https://httpbin.org/headers",
            "https://jsonplaceholder.typicode.com/posts/1"
        )
        
        val deferredList = urls.map { url ->
            async { 
                try {
                    val response = makeNetworkRequest(url)
                    println("URL: $url\nResponse Length: ${response.length} characters\n")
                    response
                } catch (e: Exception) {
                    println("请求失败 for $url: ${e.message}")
                    null
                }
            }
        }
        
        // 等待所有请求完成
        val results = awaitAll(*deferredList.toTypedArray())
        println("所有请求完成，共收到 ${results.count { it != null }} 个成功响应")
    }
}

/**
 * 主函数演示协程网络请求
 */
suspend fun main() {
    val networkExample = NetworkRequestWithCoroutines()
    
    println("=== Kotlin协程网络请求示例 ===")
    
    // 发起单个请求
    println("\n1. 发起单个网络请求:")
    try {
        val response = networkExample.makeNetworkRequest("https://httpbin.org/get")
        println("响应长度: ${response.length} 字符")
        println("响应预览: ${response.take(100)}...")
    } catch (e: Exception) {
        println("请求失败: ${e.message}")
    }
    
    println("\n2. 发起多个并发请求:")
    networkExample.makeMultipleRequests()
    
    println("\n=== 示例执行完成 ===")
}