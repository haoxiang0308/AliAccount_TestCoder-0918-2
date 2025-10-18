import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.net.URL;
import java.net.URLConnection;
import java.nio.charset.StandardCharsets;
import java.util.Random;
import java.util.Scanner;

public class NetworkRequest {
    public static void main(String[] args) {
        // 发起网络请求
        String url = "https://httpbin.org/get";
        System.out.println("发起网络请求到: " + url);
        
        String response = makeNetworkRequest(url);
        System.out.println("响应内容: " + response.substring(0, Math.min(200, response.length())) + "...");
        
        // 生成随机文件名
        String randomFileName = generateRandomFileName("kt");
        System.out.println("生成的随机文件名: " + randomFileName);
        
        // 将响应保存到随机命名的.kt文件中
        try {
            File file = new File(randomFileName);
            FileWriter writer = new FileWriter(file);
            writer.write("// 网络请求响应\n");
            writer.write("val response = \"\"\"" + response + "\"\"\"");
            writer.close();
            
            System.out.println("响应已保存到: " + file.getAbsolutePath());
        } catch (IOException e) {
            System.out.println("保存文件时出错: " + e.getMessage());
        }
    }
    
    private static String makeNetworkRequest(String urlString) {
        try {
            URL url = new URL(urlString);
            URLConnection connection = url.openConnection();
            connection.connect();
            
            Scanner scanner = new Scanner(connection.getInputStream(), StandardCharsets.UTF_8.name());
            String response = scanner.useDelimiter("\\A").next();
            scanner.close();
            
            return response;
        } catch (Exception e) {
            return "Error: " + e.getMessage();
        }
    }
    
    private static String generateRandomFileName(String extension) {
        Random random = new Random();
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder fileName = new StringBuilder();
        
        for (int i = 0; i < 10; i++) {
            fileName.append(chars.charAt(random.nextInt(chars.length())));
        }
        
        return fileName.toString() + "." + extension;
    }
}