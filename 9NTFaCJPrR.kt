/*
 * 网络请求响应数据
 * 生成时间: 2025-10-24T06:13:57.624581185
 * 随机文件名: 9NTFaCJPrR
 */

fun getApiResponse(): String {
    return """{
  "args": {}, 
  "headers": {
    "Host": "httpbin.org", 
    "User-Agent": "Java HttpClient", 
    "X-Amzn-Trace-Id": "Root=1-68fb1923-4e523729490fc51a6a6e6b66"
  }, 
  "origin": "8.222.175.211", 
  "url": "https://httpbin.org/get"
}
"""
}

fun main() {
    println("API响应数据:")
    println(getApiResponse())
}