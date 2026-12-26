SELECT
    m.MNP_REQUEST_ID,
    m.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    c.CIRCLE,
    c.CUSTOMER_TYPE,
    m.REQUEST_DATE,
    m.DONOR_OPERATOR,
    m.RECIPIENT_OPERATOR,
    m.PORTING_TYPE,
    m.REQUEST_STATUS,
    m.COMPLETION_DATE

FROM {{ ref('stg_mnp_requests') }} AS m

LEFT JOIN {{ ref('stg_customers') }} AS c
    ON m.CUSTOMER_ID = c.CUSTOMER_ID