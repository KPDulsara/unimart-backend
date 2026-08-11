-- V1__initial_schema.sql
-- Create users and products tables for UniMart database initialization

CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS products (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    image_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Optional: Insert a sample admin/user and a few products to test initial run
INSERT INTO users (username, email, password, role) VALUES
('admin', 'admin@unimart.kln.ac.lk', '$2a$10$xyzPasswordPlaceholderForSecurity12345', 'ADMIN'),
('john_doe', 'john@gmail.com', '$2a$10$xyzPasswordPlaceholderForSecurity12345', 'USER');

INSERT INTO products (name, description, price, stock_quantity, image_url) VALUES
('Premium Laptop Stand', 'Ergonomic aluminum stand for laptops up to 17 inches.', 29.99, 150, 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf'),
('Wireless Ergonomic Mouse', '2.4GHz silent wireless mouse with adjustable DPI.', 19.99, 300, 'https://images.unsplash.com/photo-1615663245857-ac93bb7c39e7'),
('Mechanical Keyboard', 'RGB backlit mechanical keyboard with blue switches.', 59.99, 85, 'https://images.unsplash.com/photo-1587829741301-dc798b83add3');
