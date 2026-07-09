with 
Orders as (
    select *
    from {{ref('stg_jaffle_shop__orders')}}
 ),

payments as (
        select  *
        from {{ref('stg_stripe__payments')}} 
       
        ),
-- logical CTEs
completed_payments as (
        select 
        order_id, 
        max(payment_created_at) as payment_finalized_date, 
        sum(amount) as total_amount_paid
        from payments
        where payment_status <> 'fail'
        group by order_id
    )

, paid_orders as (

        select 
            orders.order_id,
            orders.customer_id,
            orders.order_placed_at,
            orders.order_status,
            completed_payments.total_amount_paid,
            completed_payments.payment_finalized_date
        from orders
        left join completed_payments on orders.order_id = completed_payments.order_id
)

select * from paid_orders
