
USE job_portal;

-- 1. Insert Users
INSERT INTO users (full_name, email, password, role) VALUES
('Aarav Sharma', 'aarav@gmail.com', 'demo123', 'CANDIDATE'),
('Priya Singh', 'priya@gmail.com', 'demo123', 'CANDIDATE'),
('Rahul Verma', 'rahul@gmail.com', 'demo123', 'CANDIDATE'),
('Neha Gupta', 'neha@gmail.com', 'demo123', 'CANDIDATE'),
('Rohan Mehta', 'rohan@gmail.com', 'demo123', 'CANDIDATE'),
('Ankit Kumar', 'ankit@techcorp.com', 'demo123', 'RECRUITER'),
('Sneha Roy', 'sneha@innovate.com', 'demo123', 'RECRUITER'),
('Karan Das', 'karan@softsolutions.com', 'demo123', 'RECRUITER');

-- 2. Insert Companies
INSERT INTO companies
(company_name, recruiter_id, location, industry) VALUES
('TechCorp', 6, 'Bangalore', 'Information Technology'),
('Innovate Solutions', 7, 'Kolkata', 'Software Development'),
('SoftSolutions', 8, 'Hyderabad', 'IT Services');

-- 3. Insert Jobs
INSERT INTO jobs
(company_id, job_title, job_description, location, salary, job_type, posted_date)
VALUES
(1, 'Java Developer', 'Develop Java applications', 'Bangalore', 600000, 'Full-Time', '2026-11-01'),
(1, 'SQL Developer', 'Manage databases and queries', 'Bangalore', 500000, 'Full-Time', '2026-11-05'),
(2, 'Frontend Developer', 'Build web interfaces', 'Kolkata', 450000, 'Full-Time', '2026-11-08'),
(2, 'Data Analyst', 'Analyze business data', 'Kolkata', 550000, 'Full-Time', '2026-11-10'),
(3, 'Python Developer', 'Develop backend applications', 'Hyderabad', 650000, 'Full-Time', '2026-11-12'),
(3, 'Software Tester', 'Perform software testing', 'Hyderabad', 400000, 'Full-Time', '2026-11-15');

-- 4. Insert Applications
INSERT INTO applications
(job_id, candidate_id, application_date, application_status)
VALUES
(1, 1, '2026-11-16', 'SHORTLISTED'),
(1, 2, '2026-11-17', 'APPLIED'),
(2, 1, '2026-11-18', 'SELECTED'),
(2, 3, '2026-11-19', 'APPLIED'),
(3, 2, '2026-11-20', 'REJECTED'),
(3, 4, '2026-11-21', 'SHORTLISTED'),
(4, 3, '2026-11-22', 'APPLIED'),
(5, 4, '2026-11-23', 'SELECTED'),
(5, 5, '2026-11-24', 'APPLIED'),
(6, 5, '2026-11-25', 'SHORTLISTED');

-- 5. Insert Skills
INSERT INTO skills (skill_name) VALUES
('Java'),
('SQL'),
('Python'),
('React'),
('JavaScript'),
('HTML'),
('CSS'),
('C++');

-- 6. Insert Candidate Skills
INSERT INTO candidate_skills (candidate_id, skill_id) VALUES
(1, 1), (1, 2), (1, 8),
(2, 4), (2, 5), (2, 6),
(3, 2), (3, 3),
(4, 1), (4, 3), (4, 2),
(5, 3), (5, 5);

-- Verify inserted records
SELECT * FROM users;
SELECT * FROM companies;
SELECT * FROM jobs;
SELECT * FROM applications;
SELECT * FROM skills;
SELECT * FROM candidate_skills;
