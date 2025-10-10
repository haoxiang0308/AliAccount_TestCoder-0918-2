import java.io.File
import java.util.*

fun main() {
    // 模拟网络请求
    println("正在发起网络请求...")
    Thread.sleep(1000) // 模拟网络延迟
    val response = "网络请求返回的数据: {\"status\": \"success\", \"data\": \"Hello, Kotlin Coroutines!\"}"

    // 生成随机文件名
    val randomFileName = "request_result_${UUID.randomUUID()}.kt"

    // 将结果保存到随机命名的 .kt 文件
    val resultFile = File(randomFileName)
    resultFile.writeText(response)

    println("网络请求完成，结果已保存到: $randomFileName")
}