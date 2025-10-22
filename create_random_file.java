import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.Random;

public class create_random_file {
    public static void main(String[] args) {
        System.out.println("模拟发起网络请求...");
        
        // 模拟网络请求响应
        String[] responses = {
            "Hello from API",
            "Data retrieved successfully", 
            "API response: 200 OK",
            "Sample JSON data: {\"name\": \"test\", \"value\": 123}",
            "User data: {\"id\": 123, \"name\": \"John Doe\"}",
            "Weather data: {\"temperature\": 25, \"unit\": \"C\"}",
            "Server response time: 125ms",
            "Fetched 10 records from database"
        };
        
        Random random = new Random();
        String result = responses[random.nextInt(responses.length)];
        
        System.out.println("收到响应: " + result);
        
        // 生成随机文件名
        String randomFileName = generateRandomFileName();
        System.out.println("保存到随机文件: " + randomFileName);
        
        // 将结果保存到随机命名的.kt文件中
        String fileContent = "// 网络请求结果\n" +
                           "val result = \"" + result + "\"\n" +
                           "val timestamp = \"" + LocalDateTime.now() + "\"\n" +
                           "val requestId = \"" + (10000 + random.nextInt(90000)) + "\"\n";
        
        try {
            File file = new File(randomFileName);
            FileWriter writer = new FileWriter(file);
            writer.write(fileContent);
            writer.close();
            
            System.out.println("完成！结果已保存到 " + randomFileName);
            
            // 验证文件已创建
            if (file.exists()) {
                System.out.println("\n创建的文件内容：");
                System.out.println(fileContent);
            } else {
                System.out.println("错误：文件未创建成功");
            }
        } catch (IOException e) {
            System.out.println("发生错误: " + e.getMessage());
        }
    }
    
    private static String generateRandomFileName() {
        String chars = "abcdefghijklmnopqrstuvwxyz";
        StringBuilder sb = new StringBuilder();
        Random random = new Random();
        
        for (int i = 0; i < 10; i++) {
            sb.append(chars.charAt(random.nextInt(chars.length())));
        }
        
        return "/workspace/" + sb.toString() + ".kt";
    }
}