import io.ktor.client.*
import io.ktor.client.call.*
import io.ktor.client.engine.cio.*
import io.ktor.client.plugins.contentnegotiation.*
import io.ktor.client.request.*
import io.ktor.http.*
import io.ktor.serialization.kotlinx.json.*
import kotlinx.coroutines.*
import kotlinx.serialization.*
import kotlinx.serialization.json.Json
import java.io.File
import java.util.*

// 定义数据类用于解析API响应
@Serializable
data class Post(
    val userId: Int,
    val id: Int,
    val title: String,
    val body: String
)

// 使用Ktor客户端发起网络请求
suspend fun fetchPost(): Post? {
    val client = HttpClient(CIO) {
        install(ContentNegotiation) {
            json(Json {
                ignoreUnknownKeys = true
            })
        }
    }
    
    return try {
        println("发起网络请求获取文章数据...")
        val response: Post = client.get("https://jsonplaceholder.typicode.com/posts/1").body()
        response
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
        null
    } finally {
        client.close()
    }
}

// 生成随机文件名
fun generateRandomFileName(extension: String = ".kt"): String {
    val random = Random()
    val fileName = StringBuilder()
    
    // 生成8位随机字符作为文件名
    repeat(8) {
        val char = if (random.nextBoolean()) {
            ('a' + random.nextInt(26)).toChar()
        } else {
            ('0' + random.nextInt(10)).toChar()
        }
        fileName.append(char)
    }
    
    return "${fileName}${extension}"
}

// 将内容保存到随机命名的文件
fun saveToFile(content: String, extension: String = ".kt"): String {
    val randomFileName = generateRandomFileName(extension)
    val file = File(randomFileName)
    file.writeText(content)
    println("内容已保存到文件: ${file.absolutePath}")
    return file.absolutePath
}

fun main() = runBlocking {
    println("开始执行网络请求...")
    
    // 使用协程发起网络请求
    val post = withContext(Dispatchers.IO) {
        fetchPost()
    }
    
    if (post != null) {
        println("网络请求成功，获取到文章: ${post.title}")
        
        // 创建包含网络请求结果的Kotlin代码
        val kotlinCode = """
            // 随机生成的Kotlin文件
            // 网络请求结果: 获取文章数据
            
            data class Post(
                val userId: Int,
                val id: Int,
                val title: String,
                val body: String
            )
            
            fun getPost(): Post {
                return Post(
                    userId = ${post.userId},
                    id = ${post.id},
                    title = "${post.title}",
                    body = "${post.body}"
                )
            }
            
            fun main() {
                val post = getPost()
                println("获取的文章标题: \${post.title}")
                println("文章内容: \${post.body}")
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        val filePath = saveToFile(kotlinCode)
        
        println("任务完成！文件已保存至: $filePath")
    } else {
        println("网络请求失败，无法获取数据")
    }
}