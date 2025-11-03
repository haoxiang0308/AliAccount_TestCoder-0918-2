import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

class NetworkRequestWithCoroutines {
    suspend fun makeNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
        val connection = URL(url).openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.setRequestProperty("User-Agent", "Kotlin-Coroutine-Client/1.0")
        
        try {
            val responseCode = connection.responseCode
            println("Response Code: $responseCode")
            
            val response = StringBuilder()
            val reader = BufferedReader(InputStreamReader(connection.inputStream))
            reader.use { it.lines().forEach { line -> response.append(line).append("\n") } }
            
            response.toString()
        } finally {
            connection.disconnect()
        }
    }
    
    suspend fun saveResponseToFile(content: String, filename: String) = withContext(Dispatchers.IO) {
        java.io.FileWriter(filename).use { it.write(content) }
        println("Response saved to $filename")
    }
}

suspend fun main() {
    val networkClient = NetworkRequestWithCoroutines()
    
    // Example network request
    val url = "https://httpbin.org/get"
    
    try {
        println("Making network request to: $url")
        val response = networkClient.makeNetworkRequest(url)
        
        // Generate random filename
        val randomFileName = "response_${System.currentTimeMillis()}.txt"
        
        // Save response to file
        networkClient.saveResponseToFile(response, randomFileName)
        
        println("Network request completed successfully!")
        println("First 200 characters of response: ${response.take(200)}...")
    } catch (e: Exception) {
        println("Error during network request: ${e.message}")
        e.printStackTrace()
    }
}