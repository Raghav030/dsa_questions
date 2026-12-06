# Write your MySQL query statement below
--  select employee_id, department_id from employee where employee_id in (select employee_id from (select employee_id, count(distinct department_id) as cnt from employee group by employee_id having cnt=1) kkp) union select employee_id, department_id from employee where primary_flag ='Y'


select employee_id, department_id from employee where primary_flag = "Y"
union all
select employee_id, department_id from employee where employee_id not in ( select employee_id from employee where primary_flag ="Y")