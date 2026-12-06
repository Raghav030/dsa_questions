-- # Write your MySQL query statement below
-- select id, num from (select id, num , row_number() over (order by num desc) as rn from (select id, sum(num) as num from (select requester_id as id, count(accept_date) as num from requestaccepted group by requester_id
-- union all select accepter_id as id, count(accept_date) as num from requestaccepted group by accepter_id)klp group by id)llp )kkp where rn=1


select id, num from (select id, num, rank() over (order by num desc) as rn from (select requester_id as id, count(accepter_id) as num from (select requester_id, accepter_id from requestaccepted union  select accepter_id, requester_id from requestaccepted) all_users_with_friends group by requester_id) friends_count) num_friends_ranked where rn=1