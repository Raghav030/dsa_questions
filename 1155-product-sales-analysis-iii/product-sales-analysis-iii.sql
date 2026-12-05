# Write your MySQL query statement below
-- select product_id, year as first_year, quantity, price from sales where (product_id, year) in (select product_id, min(year) from sales group by product_id)



select product_id, year as first_year, quantity, price from (select product_id, year, quantity, price , rank() over (partition by product_id order by year) as rn from sales ) sales_with_years_ranked where rn =1