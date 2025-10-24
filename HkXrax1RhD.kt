/*
 * 网络请求响应数据
 * 生成时间: 2025-10-24T06:13:47.593747093
 * 随机文件名: HkXrax1RhD
 */

fun getApiResponse(): String {
    return """{
  "args": {}, 
  "headers": {
    "Host": "httpbin.org", 
    "User-Agent": "Java HttpClient", 
    "X-Amzn-Trace-Id": "Root=1-68fb1919-1c49030551ab08a55ea3ea52"
  }, 
  "origin": "47.237.119.188", 
  "url": "https://httpbin.org/get"
}
"""
}

fun main() {
    println("API响应数据:")
    println(getApiResponse())
}