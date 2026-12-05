# Write your MySQL query statement below
-- select concat(year(trans_date), '-', lpad(month(trans_date),2,0)) as month, country,  count(amount) as trans_count, sum(case when state = "approved" then 1 else 0 end) as approved_count, sum(amount) as trans_total_amount, sum(case when state = "approved" then amount else 0 end) as approved_total_amount from transactions group by month, country


select concat(year(trans_date), "-", lpad(month(trans_date), 2,0) ) as month , country, count(1) as trans_count, count(case when state= "approved" then 1 else null end) as approved_count, sum(amount) as trans_total_amount, sum(case when state ="approved" then amount else 0 end) as approved_total_amount from transactions group by month(trans_date), year(trans_date), country