-- Create FundHope Database and Tables
CREATE DATABASE IF NOT EXISTS fundhope;
USE fundhope;

-- Drop tables if they exist (for clean setup)
DROP TABLE IF EXISTS donations;
DROP TABLE IF EXISTS campaigns;
DROP TABLE IF EXISTS users;

-- Create users table
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    avatar VARCHAR(500),
    bio TEXT,
    location VARCHAR(255),
    website VARCHAR(255),
    role ENUM('USER', 'ADMIN') DEFAULT 'USER',
    is_verified BOOLEAN DEFAULT FALSE,
    last_login DATETIME,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_name (name)
);

-- Create campaigns table
CREATE TABLE campaigns (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    category ENUM('PERSONAL', 'SOCIAL', 'BUSINESS') NOT NULL,
    goal_amount DECIMAL(10,2) NOT NULL,
    raised_amount DECIMAL(10,2) DEFAULT 0.00,
    image_url VARCHAR(500),
    location VARCHAR(255),
    is_featured BOOLEAN DEFAULT FALSE,
    status ENUM('DRAFT', 'ACTIVE', 'COMPLETED', 'CANCELLED', 'SUSPENDED') DEFAULT 'DRAFT',
    start_date DATETIME NOT NULL,
    end_date DATETIME NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    creator_id BIGINT NOT NULL,
    FOREIGN KEY (creator_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_category (category),
    INDEX idx_status (status),
    INDEX idx_featured (is_featured),
    FULLTEXT idx_search (title, description)
);

-- Create donations table
CREATE TABLE donations (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    amount DECIMAL(10,2) NOT NULL,
    message TEXT,
    is_anonymous BOOLEAN DEFAULT FALSE,
    status ENUM('PENDING', 'COMPLETED', 'FAILED', 'REFUNDED') DEFAULT 'COMPLETED',
    payment_method VARCHAR(100),
    payment_id VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    campaign_id BIGINT NOT NULL,
    donor_id BIGINT NOT NULL,
    FOREIGN KEY (campaign_id) REFERENCES campaigns(id) ON DELETE CASCADE,
    FOREIGN KEY (donor_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_campaign (campaign_id),
    INDEX idx_donor (donor_id),
    INDEX idx_status (status)
);

-- Insert sample users (password is 'password' hashed with BCrypt)
INSERT INTO users (name, email, password, bio, location, role) VALUES
('John Doe', 'john@example.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Passionate about helping others', 'New York, USA', 'USER'),
('Jane Smith', 'jane@example.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Community organizer and activist', 'California, USA', 'USER'),
('Admin User', 'admin@fundhope.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Platform administrator', 'Global', 'ADMIN');

-- Insert sample campaigns
INSERT INTO campaigns (title, description, category, goal_amount, image_url, location, is_featured, status, start_date, end_date, creator_id) VALUES
('Help Build Clean Water Wells', 'Bringing clean, safe drinking water to families who need it most through sustainable well construction.', 'SOCIAL', 50000.00, 'https://images.pexels.com/photos/6962011/pexels-photo-6962011.jpeg?auto=compress&cs=tinysrgb&w=600', 'Kenya', TRUE, 'ACTIVE', NOW(), DATE_ADD(NOW(), INTERVAL 30 DAY), 1),
('Eco-Friendly Food Truck Business', 'Starting a sustainable food truck serving organic, locally-sourced meals to our community.', 'BUSINESS', 25000.00, 'https://images.pexels.com/photos/1395964/pexels-photo-1395964.jpeg?auto=compress&cs=tinysrgb&w=600', 'Austin, TX', FALSE, 'ACTIVE', NOW(), DATE_ADD(NOW(), INTERVAL 25 DAY), 2),
('Medical Treatment for Daughter', 'Raising funds for specialized medical treatment that could change my daughter\'s life forever.', 'PERSONAL', 75000.00, 'https://images.pexels.com/photos/3845810/pexels-photo-3845810.jpeg?auto=compress&cs=tinysrgb&w=600', 'Seattle, WA', TRUE, 'ACTIVE', NOW(), DATE_ADD(NOW(), INTERVAL 12 DAY), 1);

-- Insert sample donations
INSERT INTO donations (amount, message, is_anonymous, campaign_id, donor_id) VALUES
(100.00, 'Great cause! Happy to help.', FALSE, 1, 2),
(250.00, 'Hope this helps reach the goal!', FALSE, 1, 3),
(500.00, NULL, TRUE, 2, 1),
(75.00, 'Best wishes for your daughter.', FALSE, 3, 2);

-- Show created tables
SHOW TABLES;

-- Show sample data
SELECT 'Users:' as Table_Name;
SELECT id, name, email, role, created_at FROM users;

SELECT 'Campaigns:' as Table_Name;
SELECT id, title, category, goal_amount, raised_amount, status FROM campaigns;

SELECT 'Donations:' as Table_Name;
SELECT id, amount, campaign_id, donor_id, created_at FROM donations;
