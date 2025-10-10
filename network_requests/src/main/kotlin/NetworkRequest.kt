// File: /workspace/network_requests/src/main/kotlin/NetworkRequest.kt

import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

val client = HttpClient()

suspend fun performNetworkRequest(): String {
    val response: HttpResponse = client.get("https://httpbin.org/get")
    return response.bodyAsText()
}

fun saveToFile(content: String) {
    val fileName = "output_${UUID.randomUUID()}.kt"
    val file = File(fileName)
    file.writeText(content)
    println("Content saved to $fileName")
}

fun main() = runBlocking {
    try {
        val result = performNetworkRequest()
        saveToFile(result)
    } catch (e: Exception) {
        println("An error occurred: ${e.message}")
    } finally {
        client.close()
    }
}