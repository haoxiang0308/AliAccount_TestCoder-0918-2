import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

// 使用Kotlin协程发起网络请求的函数
suspend fun makeNetworkRequest(): String = withContext(Dispatchers.IO) {
    try {
        val url = URL("https://httpbin.org/json") // 一个返回JSON的测试API
        val connection = url.openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.setRequestProperty("Accept", "application/json")
        connection.connectTimeout = 5000
        connection.readTimeout = 5000
        
        val responseCode = connection.responseCode
        println("响应码: $responseCode")
        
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
        "网络请求失败: ${e.message}"
    }
}

// 保存内容到随机命名文件的函数
fun saveToFile(content: String): String {
    val randomFileName = "result_${System.currentTimeMillis()}_${(1000..9999).random()}.txt"
    kotlin.io.FileWriter(randomFileName).use { writer ->
        writer.write(content)
    }
    return randomFileName
}

// 主函数
fun main() = runBlocking {
    println("开始使用Kotlin协程发起网络请求...")
    
    val startTime = System.currentTimeMillis()
    val result = makeNetworkRequest()
    val endTime = System.currentTimeMillis()
    
    println("请求完成，耗时: ${endTime - startTime} ms")
    println("响应内容预览 (前200个字符):")
    println(if (result.length > 200) result.substring(0, 200) + "..." else result)
    
    val fileName = saveToFile(result)
    println("完整响应内容已保存到随机命名的文件: $fileName")
}