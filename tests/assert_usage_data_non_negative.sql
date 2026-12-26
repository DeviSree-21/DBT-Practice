SELECT *
FROM {{ ref('stg_usage') }}
WHERE DATA_USED_GB < 0