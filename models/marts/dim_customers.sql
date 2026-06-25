select
    customer_id,
    first_name,
    last_name,
    customer_name,
    first_order_date,
    most_recent_order_date,
    number_of_orders

from {{ ref('int_customer_orders') }}