sql = """-- Spring Security JDBC Authentication
-- Database: sb_sec
-- Users: admin, john, abdul
-- Passwords used when generating the BCrypt hashes:
-- admin = admin123
-- john  = john123
-- abdul = abdul123
--
-- Note: The hashes below are the ones supplied in the conversation.
-- Verify each password/hash pair by logging in after importing this script.

CREATE DATABASE IF NOT EXISTS sb_sec;
USE sb_sec;

CREATE TABLE IF NOT EXISTS users (
    username VARCHAR(50) NOT NULL PRIMARY KEY,
    password VARCHAR(100) NOT NULL,
    enabled TINYINT(1) NOT NULL
);

CREATE TABLE IF NOT EXISTS authorities (
    username VARCHAR(50) NOT NULL,
    authority VARCHAR(50) NOT NULL,
    CONSTRAINT fk_authorities_users
        FOREIGN KEY (username) REFERENCES users(username),
    CONSTRAINT uq_authorities_username_authority
        UNIQUE (username, authority)
);

-- Insert or update user records.
INSERT INTO users (username, password, enabled)
VALUES
    ('abdul', '$2a$10$6P9GKpd57AXZIJdEx4ihsuiRv3hpYrP3Q00/De54UI7J2mbYpLqIa', 1),
    ('admin', '$2a$10$CVoOsrCBE7w7ynWMDNssk.ApobJ2pTNfyXogu8TK5YimVNM5Xwg0y', 1),
    ('john',  '$2a$10$dz4PKzBzuv0D/PmiG9uqR./7uLsc4V2JYQGcDb046WuFlOaq6PX3.', 1)
ON DUPLICATE KEY UPDATE
    password = VALUES(password),
    enabled = VALUES(enabled);

-- Reset these three users' authorities to the intended roles.
DELETE FROM authorities
WHERE username IN ('abdul', 'admin', 'john');

INSERT INTO authorities (username, authority)
VALUES
    ('abdul', 'ROLE_USER'),
    ('admin', 'ROLE_ADMIN'),
    ('john', 'ROLE_USER');

-- Verify the imported records.
SELECT * FROM users ORDER BY username;
SELECT * FROM authorities ORDER BY username;
"""
path = "/mnt/data/spring_security_jdbc.sql"
with open(path, "w", encoding="utf-8") as f:
    f.write(sql)
print(path)

How to execute: Open MySQL Workbench → Open SQL Script → Select this file → Execute.

Note: The script uses your previously supplied hashes. Confirm that each hash matches its intended password by testing login.