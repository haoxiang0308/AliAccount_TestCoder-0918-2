// This file demonstrates making a network request using Kotlin Coroutines.
// Note: This is example code and requires a Kotlin environment with appropriate dependencies (e.g., OkHttp, KotlinX Coroutines) to run.

import kotlinx.coroutines.*
import java.io.IOException
import java.util.*

suspend fun performNetworkRequest(): String = withContext(Dispatchers.IO) {
    // Example using a mock request. A real implementation would use a library like OkHttp or Ktor.
    val url = "https://httpbin.org/get"
    println("Initiating network request to $url...")
    delay(1000) // Simulate network delay
    val response = "{ \"url\": \"$url\", \"status\": 200, \"message\": \"Success from mock request\" }"
    println("Received response.")
    response
}

fun main() = runBlocking {
    println("Starting main coroutine...")
    val responseDeferred = async { performNetworkRequest() }
    val response = responseDeferred.await()
    println("Final response: $response")
    println("Main coroutine finished.")
}
