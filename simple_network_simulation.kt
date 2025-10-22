import kotlin.random.Random

fun generateRandomFileName(): String {
    val chars = "abcdefghijklmnopqrstuvwxyz"
    return "/workspace/" + (1..10)
        .map { chars.random() }
        .joinToString("") + ".kt"
}

fun simulateNetworkRequest(): String {
    val responses = listOf(
        "Hello from API",
        "Data retrieved successfully", 
        "API response: 200 OK",
        "Sample JSON data: {\"name\": \"test\", \"value\": 123}",
        "User data: {\"id\": 123, \"name\": \"John Doe\"}",
        "Weather data: {\"temperature\": 25, \"unit\": \"C\"}",
        "Server response time: 125ms",
        "Fetched 10 records from database"
    )
    return responses.random()
}

fun main() {
    println("模拟发起网络请求...")
    
    // 模拟网络请求
    val result = simulateNetworkRequest()
    
    println("收到响应: $result")
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    println("保存到随机文件: $randomFileName")
    
    // 将结果保存到随机命名的.kt文件中
    val fileContent = """// 网络请求结果
val result = "$result"
val timestamp = "${java.time.LocalDateTime.now()}"
val requestId = "${Random.nextInt(10000, 99999)}"
"""
    
    java.io.File(randomFileName).writeText(fileContent)
    
    println("完成！结果已保存到 $randomFileName")
    
    // 验证文件已创建
    val createdFile = java.io.File(randomFileName)
    if (createdFile.exists()) {
        println("\n创建的文件内容：")
        println(createdFile.readText())
    } else {
        println("错误：文件未创建成功")
    }
}