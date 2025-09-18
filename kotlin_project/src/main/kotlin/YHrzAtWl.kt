import kotlinx.coroutines.*
import okhttp3.OkHttpClient
import okhttp3.Request
import java.io.IOException

// 定义一个数据类来接收返回的数据
data class ApiResponse(val status: String, val message: String)

// 模拟一个网络请求函数
suspend fun fetchData(): ApiResponse {
    // 模拟网络延迟
    delay(1000)
    // 返回模拟数据
    return ApiResponse("success", "Data fetched successfully!")
}

// 使用 OkHttp 发起真实的网络请求
suspend fun fetchRealData(url: String): String? {
    val client = OkHttpClient()
    val request = Request.Builder()
        .url(url)
        .build()

    return withContext(Dispatchers.IO) {
        try {
            val response = client.newCall(request).execute()
            response.body?.string()
        } catch (e: IOException) {
            e.printStackTrace()
            null
        }
    }
}

fun main() = runBlocking {
    println("开始执行协程任务...")

    // 并行启动两个协程来模拟网络请求
    val job1 = async { fetchData() }
    val job2 = async { fetchData() }

    // 等待结果
    val result1 = job1.await()
    val result2 = job2.await()

    println("模拟请求1结果: $result1")
    println("模拟请求2结果: $result2")

    // 发起一个真实的网络请求
    val realUrl = "https://httpbin.org/get"
    val realData = fetchRealData(realUrl)
    println("真实请求结果: $realData")

    println("所有任务执行完毕。")
}