# Write your MySQL query statement below
-- select "Low Salary" as category, sum(case when income<20000 then 1 else 0 end) as accounts_count from accounts group by category union 
-- select "Average Salary" as category, sum(case when income>=20000 and income<=50000 then 1 else 0 end) as accounts_count from accounts group by category union 
-- select "High Salary" as category, sum(case when income>50000 then 1 else 0 end) as accounts_count from accounts group by category


select "Low Salary" as category, coalesce(count(account_id), 0) as accounts_count from accounts where income<20000 union all
select "Average Salary"as category, coalesce(count(account_id),0) as accounts_count from accounts where income>=20000 and income<=50000  union all
select "High Salary" as category, coalesce(count(account_id), 0) as accounts_count from accounts where income>50000 