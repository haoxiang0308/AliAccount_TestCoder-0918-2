import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.engine.cio.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import kotlin.random.Random

suspend fun main() {
    val client = HttpClient(CIO) {
        engine {
            requestTimeout = 5000 // 5秒超时
        }
    }

    try {
        // 发起网络请求
        println("正在发起网络请求...")
        val response: HttpResponse = client.get("https://httpbin.org/get") {
            headers.append("User-Agent", "Kotlin Coroutines HttpClient")
        }
        
        val responseBody = response.bodyAsText()
        println("请求成功，响应长度: ${responseBody.length} 字符")
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        val filePath = "/workspace/$randomFileName.kt"
        
        // 将响应内容保存到随机命名的.kt文件中
        File(filePath).writeText("""
            /*
             * 网络请求响应数据
             * 生成时间: ${java.time.LocalDateTime.now()}
             * 随机文件名: $randomFileName
             */
            
            fun getApiResponse(): String {
                return ${'$'}T{responseBody}${'$'}T
            }
            
            fun main() {
                println("API响应数据:")
                println(getApiResponse())
            }
        """.trimIndent().replace("$T", "\""))
        
        println("响应数据已保存到文件: $filePath")
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    } finally {
        client.close()
    }
}

fun generateRandomFileName(): String {
    val charset = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    return (1..10)
        .map { charset.random() }
        .joinToString("")
}