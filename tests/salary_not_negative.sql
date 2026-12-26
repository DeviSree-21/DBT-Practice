SELECT *
FROM {{ ref('employees') }}
WHERE salary < 0