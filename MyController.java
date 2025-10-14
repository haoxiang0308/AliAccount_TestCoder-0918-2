import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class RandomlyNamedController {

    @GetMapping("/hello")
    public String sayHello() {
        return "Hello from the GET endpoint!";
    }
}