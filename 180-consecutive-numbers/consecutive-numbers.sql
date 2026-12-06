# Write your MySQL query statement below
-- select distinct num as ConsecutiveNums from (select *, lag(num, 1) over (order by id) as num_before, lag(num, 2) over (order by id) as num_second_before from logs) kkp where num = num_before and num = num_second_before

select distinct num as ConsecutiveNums from (select num, lead(num,1) over (order by id) as next_element, lead(num, 2) over (order by id) as second_next_element from logs) id_with_next_element where num= next_element and num= second_next_element