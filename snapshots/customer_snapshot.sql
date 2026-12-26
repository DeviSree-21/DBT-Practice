{% snapshot customer_snapshot %}

{{
    config(
        target_schema='SNAPSHOTS',
        unique_key='customer_id',
        strategy='timestamp',
        updated_at='updated_at'
    )
}}

SELECT
    customer_id,
    customer_name,
    address,
    updated_at
FROM {{ source('raw_data', 'CUSTOMER') }}

{% endsnapshot %}