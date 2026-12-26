SELECT
    PLAN_ID,
    PLAN_NAME,
    PLAN_TYPE,
    VALIDITY_DAYS,
    DATA_LIMIT_GB,
    PLAN_AMOUNT
FROM {{ source('telecom_raw', 'PLANS') }}