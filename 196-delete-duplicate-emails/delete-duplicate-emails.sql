# Write your MySQL query statement below
-- delete from person where id in (select id from (select id, email, row_number() over (partition by email order by id) as rn from person)llp where rn>1)

delete from person where id in (select id from (select id from person where id not in (select min_id  from (select email, min(id) as min_id from person group by email) id_min )  ) ids)