SELECT *
FROM {{ ref('stg_usage') }}
WHERE SMS_COUNT < 0