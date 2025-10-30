import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.http.ResponseEntity;

@RestController
public class GreetingController_qwerty123 {
    
    @GetMapping("/greeting")
    public ResponseEntity<String> getGreeting() {
        return ResponseEntity.ok("Hello, World! This is a Spring Boot REST endpoint.");
    }
    
    @GetMapping("/")
    public ResponseEntity<String> getHome() {
        return ResponseEntity.ok("Welcome to the Spring Boot application!");
    }
}