with raw as 
(
select
    id,
    orderid,
    paymentmethod,
    status,
    amount,
    created
from {{ source('stripe', 'payments') }}
),

transformed as (
        select 
            id as payment_id, 
            orderid as order_id, 
            paymentmethod as payment_method, 
            status as payment_status, 
            ROUND(amount/100, 2) as amount, 
            created  as payment_created_at
        from raw
)
select * from transformed
