import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@RestController
@SpringBootApplication
public class MyController_12345 {

    @GetMapping("/hello")
    public String getHello() {
        return "Hello from Spring Boot REST controller!";
    }
    
    @GetMapping("/api/data")
    public String getData() {
        return "Sample data from API endpoint";
    }

    public static void main(String[] args) {
        SpringApplication.run(MyController_12345.class, args);
    }
}