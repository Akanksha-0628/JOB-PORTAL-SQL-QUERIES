
USE job_portal;

-- 1. ROW_NUMBER()
-- Assign unique ranking to jobs based on salary
SELECT
    job_title,
    salary,
    ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM jobs;

-- 2. RANK()
-- Rank jobs based on salary
SELECT
    job_title,
    salary,
    RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM jobs;

-- 3. DENSE_RANK()
-- Rank jobs without skipping ranks for ties
SELECT
    job_title,
    salary,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM jobs;

-- 4. PARTITION BY
-- Rank jobs separately within each location
SELECT
    job_title,
    location,
    salary,
    DENSE_RANK() OVER (
        PARTITION BY location
        ORDER BY salary DESC
    ) AS location_rank
FROM jobs;

-- 5. Top 2 highest-paying jobs
-- Using ROW_NUMBER()
WITH RankedJobs AS (
    SELECT
        job_title,
        salary,
        ROW_NUMBER() OVER (ORDER BY salary DESC) AS rn
    FROM jobs
)
SELECT job_title, salary
FROM RankedJobs
WHERE rn <= 2;

-- 6. Rank candidates by number of applications
SELECT
    u.full_name,
    COUNT(a.application_id) AS total_applications,
    DENSE_RANK() OVER (
        ORDER BY COUNT(a.application_id) DESC
    ) AS application_rank
FROM users u
LEFT JOIN applications a
    ON u.user_id = a.candidate_id
WHERE u.role = 'CANDIDATE'
GROUP BY u.user_id, u.full_name;

-- 7. LAG()
-- Compare each job salary with the previous salary
SELECT
    job_title,
    salary,
    LAG(salary) OVER (ORDER BY salary DESC) AS previous_salary
FROM jobs;

-- 8. LEAD()
-- Compare each job salary with the next salary
SELECT
    job_title,
    salary,
    LEAD(salary) OVER (ORDER BY salary DESC) AS next_salary
FROM jobs;

-- 9. Running total of job salaries
SELECT
    job_title,
    salary,
    SUM(salary) OVER (
        ORDER BY job_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM jobs;

-- 10. COUNT() OVER()
-- Display total applications alongside each application
SELECT
    application_id,
    candidate_id,
    job_id,
    COUNT(*) OVER () AS total_applications
FROM applications;

-- 11. FIRST_VALUE()
-- Find the highest salary job in each location
SELECT DISTINCT
    location,
    FIRST_VALUE(job_title) OVER (
        PARTITION BY location
        ORDER BY salary DESC
    ) AS highest_salary_job
FROM jobs;

-- 12. NTILE()
-- Divide jobs into 3 salary groups
SELECT
    job_title,
    salary,
    NTILE(3) OVER (ORDER BY salary DESC) AS salary_group
FROM jobs;
