import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.engine.cio.*
import io.ktor.client.request.*

fun main() = runBlocking {
    val client = HttpClient(CIO)

    try {
        val response: String = client.get("https://httpbin.org/get") {
            headers.append("User-Agent", "Ktor Client")
        }.body()
        println(response)
    } catch (e: Exception) {
        println("An error occurred: ${e.message}")
    } finally {
        client.close()
    }
}