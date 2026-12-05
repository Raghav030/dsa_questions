# Write your MySQL query statement below
-- select project_id, round(avg(experience_years), 2) as average_years
-- from project p inner join Employee e on p.employee_id = e.employee_id
-- group by project_id;


select project.project_id, round(avg(experience_years),2) as average_years from project left join employee on project.employee_id = employee.employee_id group by project_id
