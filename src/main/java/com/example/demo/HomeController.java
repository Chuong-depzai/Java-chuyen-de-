package com.example.demo;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class HomeController {
    
    @GetMapping("/")
    @ResponseBody
    public String home() {
        return "<h1>Welcome to AIPO!</h1><p>Application is running successfully!</p>";
    }
    
    @GetMapping("/user/index")
    @ResponseBody
    public String userIndex() {
        return "<h1>User Index Page</h1><p>This is the user index page.</p>";
    }
}