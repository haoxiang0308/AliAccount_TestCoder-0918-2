package com.example.demo;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class RandomController {

    @GetMapping("/hello")
    public String sayHello() {
        return "Hello, World! This is a Spring Boot REST endpoint.";
    }
    
    @GetMapping("/random")
    public String getRandomMessage() {
        return "This is a random message from the GET endpoint!";
    }
}