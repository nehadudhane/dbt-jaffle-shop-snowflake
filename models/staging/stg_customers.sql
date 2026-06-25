select
    id as customer_id,
    first_name,
    last_name,
    {{ full_customer_name('first_name', 'last_name') }} as customer_name

from {{ source('jaffle_shop', 'CUSTOMERS') }}
