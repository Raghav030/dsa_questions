# Write your MySQL query statement below
-- select user_id, count(follower_id) as followers_count from followers group by user_id order by user_id


-- select users.user_id,  from followers users left join followers followers on users.user_id = followers.follower_id

-- select distinct user_id, count(distinct follower_id) as followers_count from (select distinct user_id, follower_id from followers union  select distinct follower_id, user_id from followers) users_combined group by user_id order by user_id

select user_id, count(follower_id) as followers_count from followers group by user_id order by user_id