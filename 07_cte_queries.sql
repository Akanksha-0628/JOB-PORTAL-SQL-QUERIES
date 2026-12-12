
USE job_portal;

-- 1. Basic CTE
-- Find jobs offering salary above average
WITH AverageSalary AS (
    SELECT AVG(salary) AS avg_salary
    FROM jobs
)
SELECT job_title, salary
FROM jobs, AverageSalary
WHERE salary > avg_salary;

-- 2. CTE with JOIN
-- Display candidate names and their applications
WITH CandidateApplications AS (
    SELECT candidate_id, COUNT(*) AS total_applications
    FROM applications
    GROUP BY candidate_id
)
SELECT
    u.full_name,
    ca.total_applications
FROM users u
JOIN CandidateApplications ca
    ON u.user_id = ca.candidate_id;

-- 3. CTE with GROUP BY
-- Find companies having more than one job
WITH CompanyJobs AS (
    SELECT company_id, COUNT(*) AS total_jobs
    FROM jobs
    GROUP BY company_id
)
SELECT
    c.company_name,
    cj.total_jobs
FROM companies c
JOIN CompanyJobs cj
    ON c.company_id = cj.company_id
WHERE cj.total_jobs > 1;

-- 4. Multiple CTEs
-- Analyze job applications and average salary
WITH JobCounts AS (
    SELECT job_id, COUNT(*) AS total_applications
    FROM applications
    GROUP BY job_id
),
SalaryStats AS (
    SELECT AVG(salary) AS avg_salary
    FROM jobs
)
SELECT
    j.job_title,
    j.salary,
    COALESCE(jc.total_applications, 0) AS total_applications
FROM jobs j
LEFT JOIN JobCounts jc
    ON j.job_id = jc.job_id
CROSS JOIN SalaryStats ss
WHERE j.salary > ss.avg_salary;

-- 5. CTE with HAVING
-- Find candidates who applied for at least 2 jobs
WITH ApplicationSummary AS (
    SELECT candidate_id, COUNT(*) AS total
    FROM applications
    GROUP BY candidate_id
    HAVING COUNT(*) >= 2
)
SELECT
    u.full_name,
    a.total
FROM users u
JOIN ApplicationSummary a
    ON u.user_id = a.candidate_id;

-- 6. CTE for shortlisted candidates
WITH ShortlistedCandidates AS (
    SELECT candidate_id, job_id
    FROM applications
    WHERE application_status = 'SHORTLISTED'
)
SELECT
    u.full_name,
    j.job_title
FROM ShortlistedCandidates sc
JOIN users u
    ON sc.candidate_id = u.user_id
JOIN jobs j
    ON sc.job_id = j.job_id;

-- 7. CTE with LEFT JOIN
-- Find jobs with zero applications
WITH JobApplications AS (
    SELECT job_id, COUNT(*) AS total
    FROM applications
    GROUP BY job_id
)
SELECT
    j.job_title
FROM jobs j
LEFT JOIN JobApplications ja
    ON j.job_id = ja.job_id
WHERE COALESCE(ja.total, 0) = 0;
