-- MyPlanner Database Schema
-- Based on JPA entities: UserEntity, TaskEntity, CategoryList, StatusEntity

-- Drop tables if they exist (for clean setup)
DROP TABLE IF EXISTS task;
DROP TABLE IF EXISTS categoryList;
DROP TABLE IF EXISTS user;
DROP TABLE IF EXISTS status;

-- User table
CREATE TABLE user (
    userId INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(45) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

-- Status table (predefined statuses)
CREATE TABLE status (
    statusId INT AUTO_INCREMENT PRIMARY KEY,
    statusName VARCHAR(20) NOT NULL
);

-- Insert default statuses
INSERT INTO status (statusName) VALUES ('To Do'), ('In Progress'), ('Completed');

-- Category List table
CREATE TABLE categoryList (
    categoryId INT AUTO_INCREMENT PRIMARY KEY,
    categoryName VARCHAR(50) NOT NULL,
    userId INT NOT NULL,
    FOREIGN KEY (userId) REFERENCES user(userId) ON DELETE CASCADE
);

-- Task table
CREATE TABLE task (
    taskId INT AUTO_INCREMENT PRIMARY KEY,
    topic VARCHAR(30) NOT NULL,
    description VARCHAR(100),
    statusId INT NOT NULL,
    categoryId INT,
    createTime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    startTime DATETIME,
    endTime DATETIME,
    isRemainder BOOLEAN,
    remainderTime DATETIME,
    lastUpdateTime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    userId INT NOT NULL,
    FOREIGN KEY (statusId) REFERENCES status(statusId),
    FOREIGN KEY (categoryId) REFERENCES categoryList(categoryId) ON DELETE SET NULL,
    FOREIGN KEY (userId) REFERENCES user(userId) ON DELETE CASCADE
);
