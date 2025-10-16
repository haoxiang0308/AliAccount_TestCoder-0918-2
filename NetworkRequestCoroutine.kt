import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import java.util.*

// 网络请求函数，使用协程
suspend fun makeNetworkRequest(): String = withContext(Dispatchers.IO) {
    try {
        val url = URL("https://httpbin.org/get") // 使用一个测试API
        val connection = url.openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.setRequestProperty("User-Agent", "KotlinCoroutineApp/1.0")
        
        val response = StringBuilder()
        BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
            var line: String?
            while (reader.readLine().also { line = it } != null) {
                response.append(line).append("\n")
            }
        }
        
        connection.disconnect()
        response.toString()
    } catch (e: Exception) {
        "Error: ${e.message}"
    }
}

// 主函数
fun main() = runBlocking {
    println("发起网络请求...")
    val result = makeNetworkRequest()
    println("响应结果:")
    println(result)
    
    // 生成随机文件名并保存结果
    val randomFileName = "response_${System.currentTimeMillis()}.txt"
    kotlin.io.FileWriter(randomFileName).use { writer ->
        writer.write(result)
    }
    println("响应已保存到文件: $randomFileName")
}