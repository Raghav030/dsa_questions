# Write your MySQL query statement below
-- select round(sum(case when order_date = customer_pref_delivery_date then 1 else 0 end)/ sum(1)* 100, 2) as immediate_percentage from (select *, rank() over (partition by customer_id order by order_date) as rn from delivery) deli where rn =1


select round(count(case when order_date = customer_pref_delivery_date then 1 else null end)/count(1)*100, 2) as immediate_percentage from (select delivery_id, customer_id, order_date, customer_pref_delivery_date , rank() over (partition by customer_id order by order_date asc) as rn from delivery) delivery_with_rank where rn=1