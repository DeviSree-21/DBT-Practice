SELECT *
FROM {{ ref('stg_usage') }}
WHERE CALL_MINUTES < 0