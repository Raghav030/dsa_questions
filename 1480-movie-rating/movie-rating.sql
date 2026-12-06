-- # Write your MySQL query statement below
-- select name as results from  (select  name, row_number() over(order by count(*) desc, name asc)  as rn from movierating left join users on movierating.user_id = users.user_id group by name) kkp where rn =1
-- union all
-- select title as results from (select title, row_number() over (order by avg(rating) desc, title asc) as rn from (select movie_id, rating as rating from movierating where month(created_at)=02 and year(created_at)=2020) kkp left join movies on kkp.movie_id = movies.movie_id group by title) llp where rn=1




select name as results from (select *, rank() over (order by cnt desc, name) as rn from (select movierating.user_id, name, count(movie_id) as cnt from  movierating left join users on movierating.user_id = users.user_id group by user_id, name) user_movie_count) movie_count_ranked where rn=1
union all
select title from (select *, rank() over (order by cnt desc, title) as rn from (select movierating.movie_id, title, avg(rating) as cnt from movierating  join movies on movierating.movie_id= movies.movie_id where month(created_at)= 2 and year(created_at) = 2020 group by movie_id, title) move_id_count) movie_id_ranked where rn= 1