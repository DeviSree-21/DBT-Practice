SELECT
    p.PAYMENT_ID,
    p.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    p.RECHARGE_ID,
    r.RECHARGE_DATE,
    r.PLAN_ID,
    p.PAYMENT_DATE,
    p.PAYMENT_AMOUNT,
    p.PAYMENT_METHOD,
    p.PAYMENT_STATUS

FROM {{ ref('stg_payments') }} AS p

LEFT JOIN {{ ref('stg_recharges') }} AS r
    ON p.RECHARGE_ID = r.RECHARGE_ID

LEFT JOIN {{ ref('stg_customers') }} AS c
    ON p.CUSTOMER_ID = c.CUSTOMER_ID