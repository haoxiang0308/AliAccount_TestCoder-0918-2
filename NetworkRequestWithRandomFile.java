import java.io.FileWriter;
import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.Random;

public class NetworkRequestWithRandomFile {
    
    public static void main(String[] args) {
        try {
            // 创建HttpClient实例
            HttpClient client = HttpClient.newBuilder()
                    .connectTimeout(Duration.ofSeconds(10))
                    .build();
            
            // 创建HTTP请求
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create("https://httpbin.org/get"))
                    .timeout(Duration.ofSeconds(10))
                    .header("User-Agent", "Java HttpClient")
                    .GET()
                    .build();
            
            System.out.println("正在发起网络请求...");
            
            // 发起异步请求（模拟协程行为）
            client.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                    .thenApply(HttpResponse::body)
                    .thenAccept(responseBody -> {
                        System.out.println("请求成功，响应长度: " + responseBody.length() + " 字符");
                        
                        // 生成随机文件名
                        String randomFileName = generateRandomFileName();
                        String filePath = "/workspace/" + randomFileName + ".kt";
                        
                        // 创建Kotlin文件内容
                        String kotlinFileContent = String.format(
                            "/*\n" +
                            " * 网络请求响应数据\n" +
                            " * 生成时间: %s\n" +
                            " * 随机文件名: %s\n" +
                            " */\n\n" +
                            "fun getApiResponse(): String {\n" +
                            "    return \"\"\"%s\"\"\"\n" +
                            "}\n\n" +
                            "fun main() {\n" +
                            "    println(\"API响应数据:\")\n" +
                            "    println(getApiResponse())\n" +
                            "}",
                            java.time.LocalDateTime.now(),
                            randomFileName,
                            responseBody
                        );
                        
                        // 将响应内容保存到随机命名的.kt文件中
                        try (FileWriter writer = new FileWriter(filePath)) {
                            writer.write(kotlinFileContent);
                            System.out.println("响应数据已保存到文件: " + filePath);
                        } catch (IOException e) {
                            System.err.println("写入文件时发生错误: " + e.getMessage());
                        }
                    })
                    .join(); // 等待异步操作完成
                    
        } catch (Exception e) {
            System.err.println("发生错误: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    private static String generateRandomFileName() {
        String charset = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        Random random = new Random();
        StringBuilder result = new StringBuilder();
        
        for (int i = 0; i < 10; i++) {
            result.append(charset.charAt(random.nextInt(charset.length())));
        }
        
        return result.toString();
    }
}