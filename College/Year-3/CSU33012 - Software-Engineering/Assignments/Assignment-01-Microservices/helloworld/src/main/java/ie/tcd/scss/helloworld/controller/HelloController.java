// Import Packages
package ie.tcd.scss.helloworld.controller;   // Import the package for the controller class
import org.springframework.web.bind.annotation.GetMapping; // Import Spring's web annotation for GET request mapping
import org.springframework.web.bind.annotation.RestController; // Import Spring's annotation for RESTful web services

@RestController                              // Annotate this class as a REST controller in Spring Boot
public class HelloController {

    @GetMapping("/hello")                   // Map this method to handle GET requests on "/hello" endpoint
    public String sayHello() {                 
        return "Hello, World!!!";          // Return the string "Hello, World!!!"      
    }

    @GetMapping("/howareyou")              // Map this method to handle GET requests on "/howareyou" endpoint
    public String inquire() {
        return "Grand. How are you?";      // Return the string "Grand. How are you?"
    }
}


