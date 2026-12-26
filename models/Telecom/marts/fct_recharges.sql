SELECT
    RECHARGE_ID,
    CUSTOMER_ID,
    PLAN_ID,
    RECHARGE_DATE,
    RECHARGE_AMOUNT,
    RECHARGE_STATUS
FROM {{ ref('stg_recharges') }}