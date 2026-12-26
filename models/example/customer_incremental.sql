{{ config(
    materialized='incremental'
) }}

SELECT *
FROM {{ source('raw_data', 'CUSTOMER') }}

{% if is_incremental() %}
WHERE updated_at > (
    SELECT MAX(updated_at)
    FROM {{ this }}
)
{% endif %}