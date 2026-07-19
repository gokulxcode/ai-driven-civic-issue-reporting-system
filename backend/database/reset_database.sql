-- Reset Database Script
-- WARNING: This will delete all data!
-- Use only for development/testing

USE civic_issues;

-- Disable foreign key checks temporarily
SET FOREIGN_KEY_CHECKS = 0;

-- Drop all tables
DROP TABLE IF EXISTS status_history;
DROP TABLE IF EXISTS report_images;
DROP TABLE IF EXISTS reports;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- Recreate database (optional - uncomment if needed)
-- DROP DATABASE IF EXISTS civic_issues;
-- CREATE DATABASE civic_issues CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Now run schema.sql to recreate tables

