package in.ashokit.rest;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class SecurityRestController {

    @GetMapping("/")
    public String home(){
        return "Welcome Home !";
    }

    @GetMapping("/admin")
    public String admin(){
        return "Admin authnticated";
    }

    @GetMapping("/user")
    public String user(){
        return "User Authenticated";
    }
}
