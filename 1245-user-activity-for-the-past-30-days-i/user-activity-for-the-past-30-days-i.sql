# Write your MySQL query statement below
-- select count( distinct user_id) as active_users, activity_date as day
-- from Activity
-- where activity_date between '2019-06-28' and '2019-07-26'
-- group by activity_date;


select activity_date as day, count(distinct user_id) as active_users from activity where timestampdiff(day,  activity_date, '2019-07-27')<30 and timestampdiff(day,  activity_date, '2019-07-27')>=0 group by activity_date