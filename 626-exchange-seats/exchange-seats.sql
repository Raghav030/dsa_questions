# Write your MySQL query statement below
-- select  (case when seat.id%2=0 then seat.id-1 when (seat.id = (select max(seat.id) from seat)) then seat.id else seat.id+1 end) as id, coalesce(seat.student) as student from seat order by id


select case when id %2 =0 then id-1
when id = (select max(id) from seat) and id%2 != 0 then id 
else id+1 end as id, student from seat order by id