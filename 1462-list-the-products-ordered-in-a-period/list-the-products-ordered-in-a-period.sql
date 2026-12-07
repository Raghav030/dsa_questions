# Write your MySQL query statement below
-- select product_name, sum(u

-- nit) as unit from products join orders on products.product_id = orders.product_id where month(order_date)= 2 and year(order_date)=2020 group by product_name having unit>=100

select product_name, unit from (select products.product_name, sum(unit) as unit from orders left join products on orders.product_id = products.product_id where month(order_date)=2 and year(order_date)=2020 group by product_name) product_name_and_amount where unit>=100