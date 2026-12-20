package in.ashokit;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

@SpringBootApplication
public class Application {
    public static void main(String[] args) {
        SpringApplication.run(Application.class, args);
        // BycryptCode generator
//        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
//
//                String adminPassword = encoder.encode("admin123");
//                String johnPassword = encoder.encode("john123");
//                String abdulPassword = encoder.encode("abdul123");
//
//                System.out.println("ADMIN: " + adminPassword);
//                System.out.println("JOHN: " + johnPassword);
//                System.out.println("ABDUL: " + abdulPassword);
            }
        }


