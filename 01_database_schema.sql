
-- JOB PORTAL DATABASE MANAGEMENT SYSTEM
-- Database: MySQL 8.0+

CREATE DATABASE IF NOT EXISTS job_portal;
USE job_portal;

-- 1. Users Table
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('CANDIDATE', 'RECRUITER') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Companies Table
CREATE TABLE companies (
    company_id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(150) NOT NULL,
    recruiter_id INT NOT NULL,
    location VARCHAR(100),
    industry VARCHAR(100),
    FOREIGN KEY (recruiter_id)
        REFERENCES users(user_id)
);

-- 3. Jobs Table
CREATE TABLE jobs (
    job_id INT PRIMARY KEY AUTO_INCREMENT,
    company_id INT NOT NULL,
    job_title VARCHAR(150) NOT NULL,
    job_description TEXT,
    location VARCHAR(100),
    salary DECIMAL(10,2),
    job_type VARCHAR(50),
    posted_date DATE DEFAULT (CURRENT_DATE),
    status ENUM('OPEN', 'CLOSED') DEFAULT 'OPEN',
    FOREIGN KEY (company_id)
        REFERENCES companies(company_id)
);

-- 4. Applications Table
CREATE TABLE applications (
    application_id INT PRIMARY KEY AUTO_INCREMENT,
    job_id INT NOT NULL,
    candidate_id INT NOT NULL,
    application_date DATE DEFAULT (CURRENT_DATE),
    application_status ENUM(
        'APPLIED', 'SHORTLISTED', 'REJECTED', 'SELECTED'
    ) DEFAULT 'APPLIED',
    UNIQUE (job_id, candidate_id),
    FOREIGN KEY (job_id) REFERENCES jobs(job_id),
    FOREIGN KEY (candidate_id) REFERENCES users(user_id)
);

-- 5. Skills Table
CREATE TABLE skills (
    skill_id INT PRIMARY KEY AUTO_INCREMENT,
    skill_name VARCHAR(100) UNIQUE NOT NULL
);

-- 6. Candidate Skills Table
CREATE TABLE candidate_skills (
    candidate_id INT NOT NULL,
    skill_id INT NOT NULL,
    PRIMARY KEY (candidate_id, skill_id),
    FOREIGN KEY (candidate_id) REFERENCES users(user_id),
    FOREIGN KEY (skill_id) REFERENCES skills(skill_id)
);

-- Verify table creation
SHOW TABLES;
