
-- JOB PORTAL DATABASE
-- INDEXING AND QUERY OPTIMIZATION
-- MySQL 8.0+

USE job_portal;

-- 1. Create indexes on frequently searched columns

CREATE INDEX idx_jobs_company_id
ON jobs(company_id);

CREATE INDEX idx_jobs_location_salary
ON jobs(location, salary);

CREATE INDEX idx_applications_candidate_id
ON applications(candidate_id);

CREATE INDEX idx_applications_job_status
ON applications(job_id, application_status);

CREATE INDEX idx_users_role
ON users(role);


-- 2. Display indexes of jobs table

SHOW INDEX FROM jobs;


-- 3. Display indexes of applications table

SHOW INDEX FROM applications;


-- 4. Analyze query execution plan

EXPLAIN
SELECT job_id, job_title, salary
FROM jobs
WHERE location = 'Bangalore'
AND salary > 500000;


-- 5. Analyze JOIN query execution plan

EXPLAIN
SELECT
    j.job_title,
    a.application_status
FROM applications a
JOIN jobs j
ON a.job_id = j.job_id
WHERE a.application_status = 'SHORTLISTED';


-- 6. Optimized query: Select only required columns

SELECT
    job_title,
    location,
    salary
FROM jobs
WHERE status = 'OPEN'
ORDER BY salary DESC;


-- 7. Count applications for each job

SELECT
    job_id,
    COUNT(*) AS total_applications
FROM applications
GROUP BY job_id;


-- 8. Check table structure

DESCRIBE jobs;
DESCRIBE applications;
