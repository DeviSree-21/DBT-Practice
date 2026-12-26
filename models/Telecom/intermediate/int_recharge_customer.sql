SELECT
    r.RECHARGE_ID,
    r.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    r.PLAN_ID,
    r.RECHARGE_DATE,
    r.RECHARGE_AMOUNT,
    r.RECHARGE_STATUS

FROM {{ ref('stg_recharges') }} AS r

LEFT JOIN {{ ref('stg_customers') }} AS c
    ON r.CUSTOMER_ID = c.CUSTOMER_ID


    