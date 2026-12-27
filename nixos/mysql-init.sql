-- Локальный пользователь для DBeaver (только localhost)
CREATE DATABASE IF NOT EXISTS `aiko` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'aiko'@'localhost' IDENTIFIED WITH caching_sha2_password BY 'aiko';
CREATE USER IF NOT EXISTS 'aiko'@'127.0.0.1' IDENTIFIED WITH caching_sha2_password BY 'aiko';
GRANT ALL PRIVILEGES ON *.* TO 'aiko'@'localhost' WITH GRANT OPTION;
GRANT ALL PRIVILEGES ON *.* TO 'aiko'@'127.0.0.1' WITH GRANT OPTION;
FLUSH PRIVILEGES;
