# Write your MySQL query statement below
-- select case when min(salary)= max(salary) then null else min(salary) end  as SecondHighestSalary from (select id, salary, dense_rank() over (order by salary desc) as rn from employee) kkp where rn <=2

select case when min(salary)= max(salary) then null else min(salary) end as SecondHighestSalary from (select id, salary, dense_rank() over (order by salary desc) as rn from employee) salries_ranked where rn<= 2