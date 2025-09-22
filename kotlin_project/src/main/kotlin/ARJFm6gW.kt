import kotlinx.coroutines.*
import okhttp3.OkHttpClient
import okhttp3.Request
import java.io.IOException

// 定义一个数据类来接收API响应
data class ApiResponse(val userId: Int, val id: Int, val title: String, val completed: Boolean)

fun main() = runBlocking {
    // 创建一个OkHttpClient实例
    val client = OkHttpClient()

    // 定义一个挂起函数来执行网络请求
    suspend fun fetchData(): String? {
        // 将阻塞式调用切换到IO线程池
        return withContext(Dispatchers.IO) {
            val request = Request.Builder()
                .url("https://jsonplaceholder.typicode.com/todos/1")
                .build()

            try {
                val response = client.newCall(request).execute()
                response.body?.string()
            } catch (e: IOException) {
                e.printStackTrace()
                null
            }
        }
    }

    // 启动一个协程来执行网络请求
    val job = async {
        println("开始发起网络请求...")
        val result = fetchData()
        println("请求完成，结果: $result")
        result
    }

    // 等待协程完成并获取结果
    val data = job.await()
    println("最终数据: $data")
}