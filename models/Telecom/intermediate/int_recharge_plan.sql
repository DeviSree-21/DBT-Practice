SELECT
    r.RECHARGE_ID,
    r.CUSTOMER_ID,
    r.PLAN_ID,
    p.PLAN_NAME,
    p.PLAN_TYPE,
    p.VALIDITY_DAYS,
    p.DATA_LIMIT_GB,
    r.RECHARGE_DATE,
    r.RECHARGE_AMOUNT,
    r.RECHARGE_STATUS

FROM {{ ref('stg_recharges') }} AS r

LEFT JOIN {{ ref('stg_plans') }} AS p
    ON r.PLAN_ID = p.PLAN_ID