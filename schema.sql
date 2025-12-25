-- MySQL DDL for Todo List Application
-- This schema defines the structure for a simple todo list application

-- Create database (optional - uncomment if needed)
-- CREATE DATABASE IF NOT EXISTS todo_app DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
-- USE todo_app;

-- Drop table if exists (for development/testing purposes)
DROP TABLE IF EXISTS todos;

-- Create todos table
CREATE TABLE todos (
    -- Primary key
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    
    -- Todo content
    title VARCHAR(255) NOT NULL COMMENT 'Todo title/summary',
    description TEXT COMMENT 'Detailed description of the todo item',
    
    -- Status tracking
    completed BOOLEAN DEFAULT FALSE COMMENT 'Whether the todo is completed',
    
    -- Timestamps
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT 'When the todo was created',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'When the todo was last updated',
    
    -- Indexes
    INDEX idx_completed (completed),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Todo items table';
