
USE job_portal;

-- 1. INNER JOIN
-- Find candidates who have applied for jobs
SELECT
    u.full_name,
    j.job_title,
    a.application_status
FROM applications a
INNER JOIN users u
    ON a.candidate_id = u.user_id
INNER JOIN jobs j
    ON a.job_id = j.job_id;

-- 2. LEFT JOIN
-- Display all jobs, including jobs with no applications
SELECT
    j.job_title,
    a.application_id,
    a.application_status
FROM jobs j
LEFT JOIN applications a
    ON j.job_id = a.job_id;

-- 3. RIGHT JOIN
-- Display all companies and their job postings
SELECT
    c.company_name,
    j.job_title
FROM jobs j
RIGHT JOIN companies c
    ON j.company_id = c.company_id;

-- 4. SELF JOIN
-- Find pairs of candidates having the same role
SELECT
    u1.full_name AS Candidate_1,
    u2.full_name AS Candidate_2,
    u1.role
FROM users u1
JOIN users u2
    ON u1.role = u2.role
    AND u1.user_id < u2.user_id
WHERE u1.role = 'CANDIDATE';

-- 5. CROSS JOIN
-- Generate all possible candidate-job combinations
SELECT
    u.full_name,
    j.job_title
FROM users u
CROSS JOIN jobs j
WHERE u.role = 'CANDIDATE';

-- 6. Multiple JOINs
-- Display candidate, skills and application details
SELECT
    u.full_name,
    s.skill_name,
    j.job_title,
    a.application_status
FROM users u
INNER JOIN candidate_skills cs
    ON u.user_id = cs.candidate_id
INNER JOIN skills s
    ON cs.skill_id = s.skill_id
LEFT JOIN applications a
    ON u.user_id = a.candidate_id
LEFT JOIN jobs j
    ON a.job_id = j.job_id
WHERE u.role = 'CANDIDATE';

-- 7. JOIN with GROUP BY
-- Count applications received by each job
SELECT
    j.job_title,
    COUNT(a.application_id) AS total_applications
FROM jobs j
LEFT JOIN applications a
    ON j.job_id = a.job_id
GROUP BY j.job_id, j.job_title;

-- 8. JOIN three tables
-- Find companies and their job application counts
SELECT
    c.company_name,
    j.job_title,
    COUNT(a.application_id) AS total_applications
FROM companies c
INNER JOIN jobs j
    ON c.company_id = j.company_id
LEFT JOIN applications a
    ON j.job_id = a.job_id
GROUP BY c.company_id, c.company_name,
         j.job_id, j.job_title;
