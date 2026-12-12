
USE job_portal;

-- 1. COUNT: Total number of candidates
SELECT COUNT(*) AS total_candidates
FROM users
WHERE role = 'CANDIDATE';

-- 2. COUNT: Total number of job postings
SELECT COUNT(*) AS total_jobs
FROM jobs;

-- 3. SUM: Total salary offered by all jobs
SELECT SUM(salary) AS total_salary
FROM jobs;

-- 4. AVG: Average salary offered
SELECT ROUND(AVG(salary), 2) AS average_salary
FROM jobs;

-- 5. MAX: Highest salary offered
SELECT MAX(salary) AS highest_salary
FROM jobs;

-- 6. MIN: Lowest salary offered
SELECT MIN(salary) AS lowest_salary
FROM jobs;

-- 7. GROUP BY: Count jobs in each location
SELECT
    location,
    COUNT(*) AS total_jobs
FROM jobs
GROUP BY location;

-- 8. GROUP BY: Count applications by status
SELECT
    application_status,
    COUNT(*) AS total_applications
FROM applications
GROUP BY application_status;

-- 9. HAVING: Locations having more than one job
SELECT
    location,
    COUNT(*) AS total_jobs
FROM jobs
GROUP BY location
HAVING COUNT(*) > 1;

-- 10. GROUP BY + HAVING: Companies with multiple job postings
SELECT
    c.company_name,
    COUNT(j.job_id) AS total_jobs
FROM companies c
INNER JOIN jobs j
    ON c.company_id = j.company_id
GROUP BY c.company_id, c.company_name
HAVING COUNT(j.job_id) > 1;

-- 11. AVG + GROUP BY: Average salary by location
SELECT
    location,
    ROUND(AVG(salary), 2) AS average_salary
FROM jobs
GROUP BY location;

-- 12. COUNT DISTINCT: Number of candidates who applied
SELECT
    COUNT(DISTINCT candidate_id) AS unique_applicants
FROM applications;

-- 13. GROUP BY + ORDER BY
-- Locations ranked by number of applications
SELECT
    j.location,
    COUNT(a.application_id) AS total_applications
FROM jobs j
LEFT JOIN applications a
    ON j.job_id = a.job_id
GROUP BY j.location
ORDER BY total_applications DESC;

-- 14. HAVING with AVG
-- Locations with average salary above 500000
SELECT
    location,
    AVG(salary) AS average_salary
FROM jobs
GROUP BY location
HAVING AVG(salary) > 500000;
