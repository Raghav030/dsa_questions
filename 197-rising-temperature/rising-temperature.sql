# Write your MySQL query statement below
-- select id from (select distinct id, temperature, lag(temperature,1) over (order by recorddate) as previous_date_temperature from weather) temperature_with_previous_date_temperature where temperature> previous_date_temperature
-- select current_weather.id, previous_day_weather.recorddate+1 from weather current_weather join weather previous_day_weather on  timestampdiff(day, previous_day_weather.recorddate, current_weather.recorddate)=1 and current_weather.temperature> previous_day_weather.temperature

-- select id from (select *, lag(temperature, 1) over (order by recorddate) as previous_temprature from weather) temprature_with_previous_temprature where temperature> previous_temprature

select current_weather.id as Id from weather current_weather inner join weather previous_weather on timestampdiff(day, cast(previous_weather.recorddate as date) , cast(current_weather.recorddate as date))=1 where current_weather.temperature > previous_weather.temperature