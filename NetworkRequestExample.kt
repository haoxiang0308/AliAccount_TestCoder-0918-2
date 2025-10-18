import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun performNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 返回模拟的响应数据
        "{\n  \"userId\": 1,\n  \"id\": 1,\n  \"title\": \"delectus aut autem\",\n  \"completed\": false\n}"
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    val fileName = StringBuilder()
    
    for (i in 0 until 10) {
        fileName.append(chars[random.nextInt(chars.length)])
    }
    
    return "${fileName}.kt"
}

// 主函数
fun main() = runBlocking {
    try {
        println("发起网络请求...")
        val response = performNetworkRequest()
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        val filePath = "/workspace/$randomFileName"
        
        // 创建包含响应数据的Kotlin代码
        val fileContent = """|// Generated file with network response
                             |
                             |fun getNetworkResponse(): String {
                             |    return ${"\"\"\"$response\"\"\"".replace("\n", "\n    ")}
                             |}
                             |
                             |fun main() {
                             |    println("网络响应数据:")
                             |    println(getNetworkResponse())
                             |}""".trimMargin()
        
        // 保存到随机命名的.kt文件
        File(filePath).writeText(fileContent)
        
        println("网络请求完成！响应已保存到文件: $randomFileName")
        println("文件内容:")
        println(fileContent)
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}