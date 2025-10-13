import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

fun main() = runBlocking {
    val url = "https://api.github.com/users/octocat"

    try {
        val job = async {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("Accept", "application/json")

            val response = StringBuilder()
            BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
                var line: String?
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
            }
            connection.disconnect()
            response.toString()
        }

        val result = job.await()
        println("Response from $url:")
        println(result)

    } catch (e: Exception) {
        e.printStackTrace()
    }
}