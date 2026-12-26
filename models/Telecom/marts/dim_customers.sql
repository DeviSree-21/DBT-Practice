SELECT
    CUSTOMER_ID,
    CUSTOMER_NAME,
    CIRCLE,
    CUSTOMER_TYPE,
    REGISTRATION_DATE,
    STATUS
FROM {{ ref('stg_customers') }}