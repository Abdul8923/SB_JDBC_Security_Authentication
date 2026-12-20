# 🔐 Spring Security – JDBC Authentication & Role-Based Authorization

<p align="center">
  <img src="https://img.shields.io/badge/Java-17-orange?style=for-the-badge&logo=openjdk" />
  <img src="https://img.shields.io/badge/Spring%20Boot-4.2.1-brightgreen?style=for-the-badge&logo=springboot" />
  <img src="https://img.shields.io/badge/Spring%20Security-Authentication-success?style=for-the-badge&logo=springsecurity" />
  <img src="https://img.shields.io/badge/MySQL-Database-blue?style=for-the-badge&logo=mysql" />
</p>

## 🚀 About the Project

A Spring Boot application demonstrating **JDBC-based authentication and role-based authorization** using Spring Security.

User credentials and authorities are stored in a MySQL database. Passwords are securely encrypted using BCrypt, and endpoint access is controlled based on user roles.

## ⚡ Features

- JDBC Authentication using `JdbcUserDetailsManager`
- BCrypt password encryption
- Role-Based Access Control (RBAC)
- Admin and User authorization
- Custom endpoint security
- Form-based login
- Secure logout functionality
- Session invalidation after logout
- MySQL integration

## 🛠️ Tech Stack

| Technology | Usage |
|---|---|
| Java 17 | Programming Language |
| Spring Boot | Application Framework |
| Spring Security | Authentication & Authorization |
| JDBC | Database Connectivity |
| MySQL | Database |
| Maven | Dependency Management |

## 🔑 Authorization Rules

| Role | `/` | `/user` | `/admin` |
|---|---|---|---|
| ADMIN | ✅ | ✅ | ✅ |
| USER | ✅ | ✅ | ❌ |
| Unauthenticated | ✅ | ❌ | ❌ |

## 🔒 Security Implementation

**Password Encoding:**

```java
@Bean
public PasswordEncoder passwordEncoder() {
    return new BCryptPasswordEncoder();
}
```

**Endpoint Authorization:**

```java
.authorizeHttpRequests(auth -> auth
    .requestMatchers("/").permitAll()
    .requestMatchers("/admin").hasRole("ADMIN")
    .requestMatchers("/user").hasAnyRole("ADMIN", "USER")
    .anyRequest().authenticated()
)
```

## 🚪 Login & Logout

- Login URL: `http://localhost:8080/login`
- Logout URL: [http://localhost:8080/logout](http://localhost:8080/logout)

## 🗄️ Database Structure

**users**
- username
- password
- enabled

**authorities**
- username
- authority

Example authorities:
- `ROLE_ADMIN`
- `ROLE_USER`

## ▶️ Run the Application

1. Clone the repository.
2. Configure your MySQL database in `application.yml`.
3. Create the `users` and `authorities` tables.
4. Add users with BCrypt-encoded passwords and their respective roles.
5. Run the application:

```bash
mvn clean install
mvn spring-boot:run
```

Open: `http://localhost:8080`

## 🎯 Key Learning

This project demonstrates how Spring Security authenticates users from a database, validates BCrypt passwords, manages sessions, handles logout, and restricts endpoint access according to assigned roles.

---

<p align="center">
  <b>Built with ☕ Java & Spring Security</b><br/>
  Learning. Building. Securing.
</p>
