
USE job_portal;

-- 1. Single Row Subquery
-- Find jobs offering salary above average salary
SELECT job_title, salary
FROM jobs
WHERE salary > (
    SELECT AVG(salary)
    FROM jobs
);

-- 2. Highest Salary
SELECT job_title, salary
FROM jobs
WHERE salary = (
    SELECT MAX(salary)
    FROM jobs
);

-- 3. Second Highest Salary
SELECT MAX(salary) AS second_highest_salary
FROM jobs
WHERE salary < (
    SELECT MAX(salary)
    FROM jobs
);

-- 4. Multiple Row Subquery
-- Find candidates who applied for a job
SELECT full_name
FROM users
WHERE user_id IN (
    SELECT candidate_id
    FROM applications
);

-- 5. NOT IN
-- Find candidates who have not applied for any job
SELECT full_name
FROM users
WHERE role = 'CANDIDATE'
AND user_id NOT IN (
    SELECT candidate_id
    FROM applications
);

-- 6. Correlated Subquery
-- Find jobs having more applications than
-- the average applications per job
SELECT j.job_title
FROM jobs j
WHERE (
    SELECT COUNT(*)
    FROM applications a
    WHERE a.job_id = j.job_id
) > (
    SELECT AVG(application_count)
    FROM (
        SELECT COUNT(*) AS application_count
        FROM jobs j2
        LEFT JOIN applications a2
            ON j2.job_id = a2.job_id
        GROUP BY j2.job_id
    ) AS job_stats
);

-- 7. EXISTS
-- Find candidates who have submitted applications
SELECT u.full_name
FROM users u
WHERE u.role = 'CANDIDATE'
AND EXISTS (
    SELECT 1
    FROM applications a
    WHERE a.candidate_id = u.user_id
);

-- 8. NOT EXISTS
-- Find candidates without applications
SELECT u.full_name
FROM users u
WHERE u.role = 'CANDIDATE'
AND NOT EXISTS (
    SELECT 1
    FROM applications a
    WHERE a.candidate_id = u.user_id
);

-- 9. Nested Subquery
-- Find candidates having Java skill
SELECT full_name
FROM users
WHERE user_id IN (
    SELECT candidate_id
    FROM candidate_skills
    WHERE skill_id = (
        SELECT skill_id
        FROM skills
        WHERE skill_name = 'Java'
    )
);

-- 10. Subquery with GROUP BY
-- Find companies having more than one job
SELECT company_name
FROM companies
WHERE company_id IN (
    SELECT company_id
    FROM jobs
    GROUP BY company_id
    HAVING COUNT(*) > 1
);
