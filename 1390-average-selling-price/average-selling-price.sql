# Write your MySQL query statement below
-- select prices.product_id, round(coalesce(sum(unitssold.units* prices.price)/ sum(units), 0) , 2) as average_price from prices left join unitssold on prices.product_id = unitssold.product_id and unitssold.purchase_date >= prices.start_date and unitssold.purchase_date <=prices.end_date group by prices.product_id



select prices.product_id, round(coalesce(sum(unitssold.units* prices.price)/sum(units), 0), 2) as average_price from prices left join unitssold on prices.product_id = unitssold.product_id and unitssold.purchase_date between prices.start_date and prices.end_date group by product_id