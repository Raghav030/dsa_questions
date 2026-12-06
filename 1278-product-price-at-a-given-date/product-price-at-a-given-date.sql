# Write your MySQL query statement below
-- select product_id, new_price as price from products where (product_id, change_date) in (select product_id, max(change_date) as change_date from products where change_date<='2019-08-16' group by product_id)
-- union select product_id, 10 as price from products where product_id not in (select product_id from products where change_date<='2019-08-16')

select product_id, new_price as price from (select product_id, new_price, change_date, rank() over (partition by product_id order by change_date desc) as rn from Products where change_date<='2019-08-16') products_date_price_befor_date where rn=1
union 
select product_id, 10 as price from Products where product_id not in (select product_id from Products where change_date<='2019-08-16') 