# Write your MySQL query statement below
-- select department, employee, salary from (select department.name as department, employee.name as employee, employee.salary, dense_rank() over (partition by departmentid order by salary desc) as rn from employee join department on employee.departmentid = department.id) kko where rn<=3


select department, employee, salary from (select  department.name as department, employee.name as employee, employee.salary, dense_rank() over (partition by departmentid order by employee.salary desc) as rn from employee left join department on employee.departmentid = department.id) department_salaries_ranked where rn<=3