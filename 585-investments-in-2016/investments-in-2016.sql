# Write your MySQL query statement below
-- select round(sum(tiv_2016),2) as tiv_2016 from insurance where (lat, lon)  in (select lat, lon from (select lat, lon, count(*) as cnt from insurance group by lat, lon having cnt=1) ko) and tiv_2015 in (select tiv_2015 from (select tiv_2015, count(*) as cnt from insurance group by tiv_2015 having cnt>1) kp)


with allowed_tiv_2015 as (select tiv_2015 from  (select tiv_2015, count(pid) as cnt from insurance group by tiv_2015 having cnt>1) tiv_2015_count),
allowed_lat_lon as (select lat, lon from (select lat, lon , count(*) as cnt from insurance group by lat, lon having cnt=1) lat_lon_count) 
select round(sum(tiv_2016),2) as tiv_2016 from insurance where tiv_2015 in (select tiv_2015 from allowed_tiv_2015) and (lat, lon) in (select lat, lon from allowed_lat_lon)