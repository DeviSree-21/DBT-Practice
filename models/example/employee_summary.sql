SELECT
    department,
    COUNT(*) AS employee_count,
    MAX(salary) AS max_salary
FROM {{ ref('employees') }}
GROUP BY department