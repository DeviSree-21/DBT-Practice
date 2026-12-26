SELECT
    USAGE_ID,
    CUSTOMER_ID,
    USAGE_DATE,
    DATA_USED_GB,
    CALL_MINUTES,
    SMS_COUNT
FROM {{ source('telecom_raw', 'USAGE') }}