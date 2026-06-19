-- Database Schema for Data Integrity Blockchain Project
-- Run this script in MySQL to create the required database

-- Create database
CREATE DATABASE IF NOT EXISTS mjbc01_2025;
USE mjbc01_2025;

-- ============================================
-- USER TABLES
-- ============================================

-- Data Owner table
CREATE TABLE IF NOT EXISTS owner (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age VARCHAR(10),
    gender VARCHAR(10),
    password VARCHAR(100) NOT NULL,
    city VARCHAR(50)
);

-- Data User table
CREATE TABLE IF NOT EXISTS user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age VARCHAR(10),
    gender VARCHAR(10),
    password VARCHAR(100) NOT NULL,
    city VARCHAR(50)
);

-- ============================================
-- FILE MANAGEMENT TABLES
-- ============================================

-- Uploaded files table (stores encrypted files)
CREATE TABLE IF NOT EXISTS upload (
    fid VARCHAR(50) PRIMARY KEY,
    email VARCHAR(100) NOT NULL,
    filename VARCHAR(255) NOT NULL,
    data LONGBLOB,
    filekey VARCHAR(50),
    en_key VARCHAR(255),
    contenttype VARCHAR(100),
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- BLOCKCHAIN TABLES
-- ============================================

-- Blockchain blocks storage
CREATE TABLE IF NOT EXISTS blockchain (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pre_hash VARCHAR(255) NOT NULL,
    hash VARCHAR(255) NOT NULL,
    data TEXT,
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- ACCESS CONTROL TABLES
-- ============================================

-- File access requests
CREATE TABLE IF NOT EXISTS request (
    rid INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) NOT NULL,
    fid VARCHAR(50) NOT NULL,
    oid VARCHAR(100) NOT NULL,
    requests VARCHAR(20) DEFAULT 'Pending',
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Shared decryption keys
CREATE TABLE IF NOT EXISTS ukeys (
    id INT AUTO_INCREMENT PRIMARY KEY,
    from_email VARCHAR(100) NOT NULL,
    to_email VARCHAR(100) NOT NULL,
    fid VARCHAR(50) NOT NULL,
    key_value VARCHAR(255),
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- ACTIVITY LOGGING
-- ============================================

-- User activity log
CREATE TABLE IF NOT EXISTS activity (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) NOT NULL,
    activity VARCHAR(255) NOT NULL,
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- SAMPLE DATA (Optional - for testing)
-- ============================================

-- Insert sample owner (password: admin123)
-- INSERT INTO owner (name, email, age, gender, password, city) 
-- VALUES ('Test Owner', 'owner@test.com', '25', 'Male', 'admin123', 'New York');

-- Insert sample user (password: user123)
-- INSERT INTO user (name, email, age, gender, password, city) 
-- VALUES ('Test User', 'user@test.com', '25', 'Male', 'user123', 'New York');