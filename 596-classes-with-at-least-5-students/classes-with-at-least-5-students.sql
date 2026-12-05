# Write your MySQL query statement below
-- select class
-- from courses
-- having count(distinct student)>=5;



-- select class from courses  group by class having count(student)>=5

select class from (select class, count(student) as cnt from courses group by class ) classes_with_student_numbers where cnt>=5