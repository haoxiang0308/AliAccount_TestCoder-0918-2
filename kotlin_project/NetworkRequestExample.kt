import kotlinx.coroutines.*
import java.net.URL
import java.util.Scanner

// 数据类，用于表示从网络获取的数据
data class NetworkResponse(val data: String)

// 模拟的网络请求函数
suspend fun fetchData(url: String): NetworkResponse {
    return withContext(Dispatchers.IO) {
        try {
            // 模拟网络延迟
            delay(1000)
            val connection = URL(url).openStream()
            val scanner = Scanner(connection, "UTF-8").useDelimiter("\\A")
            val data = if (scanner.hasNext()) scanner.next() else ""
            NetworkResponse(data)
        } catch (e: Exception) {
            NetworkResponse("Error: ${e.message}")
        }
    }
}

// 主协程
fun main() = runBlocking {
    println("开始发起网络请求...")
    
    // 启动一个新协程来执行网络请求
    val job = async {
        fetchData("https://httpbin.org/get")
    }
    
    // 等待结果
    val result = job.await()
    println("请求结果: ${result.data}")
}