
USE job_portal;

-- =====================================
-- 1. SELECT: Retrieve all candidates
-- =====================================
SELECT *
FROM users
WHERE role = 'CANDIDATE';

-- 2. SELECT: Find a candidate by email
SELECT *
FROM users
WHERE email = 'aarav@gmail.com';

-- 3. INSERT: Add a new candidate
INSERT INTO users (full_name, email, password, role)
VALUES ('Meera Joshi', 'meera@gmail.com', 'demo123', 'CANDIDATE');

-- 4. UPDATE: Update candidate email
UPDATE users
SET email = 'aarav.sharma@gmail.com'
WHERE user_id = 1;

-- 5. UPDATE: Change application status
UPDATE applications
SET application_status = 'SHORTLISTED'
WHERE application_id = 2;

-- 6. DELETE: Remove a candidate skill
DELETE FROM candidate_skills
WHERE candidate_id = 5
AND skill_id = 5;

-- 7. DELETE: Remove a job application
DELETE FROM applications
WHERE application_id = 10;

-- 8. ORDER BY: Sort jobs by salary
SELECT job_title, salary
FROM jobs
ORDER BY salary DESC;

-- 9. LIMIT: Find top 3 highest-paying jobs
SELECT job_title, salary
FROM jobs
ORDER BY salary DESC
LIMIT 3;

-- 10. DISTINCT: Display unique job locations
SELECT DISTINCT location
FROM jobs;

-- 11. BETWEEN: Find jobs within salary range
SELECT job_title, salary
FROM jobs
WHERE salary BETWEEN 450000 AND 600000;

-- 12. LIKE: Search jobs by title
SELECT *
FROM jobs
WHERE job_title LIKE '%Developer%';

-- 13. IN: Find jobs in selected locations
SELECT *
FROM jobs
WHERE location IN ('Kolkata', 'Bangalore');

-- 14. IS NULL: Find jobs without description
SELECT *
FROM jobs
WHERE job_description IS NULL;
