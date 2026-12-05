# Write your MySQL query statement below
-- select distinct customer_id from customer where customer_id not in (select customer_id from (select distinct customer.customer_id, customer.product_key from product outer join customer on 1=1 where product_key is null)kl) 

-- select distinct customer_id from customer where customer_id in (select customer_id from (select customer_id, count(distinct product_key) as cnt from (select distinct customer.customer_id, product.product_key from customer left join product on customer.product_key = product.product_key)ipp group by customer_id having cnt = (select count(*) from product)) jkmp)

-- select customer


select customer_id from (select customer_id, count(distinct product.product_key) as distinct_product_count from customer left join product on customer.product_key = product.product_key group by customer_id) customer_with_distinct_key_products where distinct_product_count = (select count(product_key) from product)