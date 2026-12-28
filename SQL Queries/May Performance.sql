SELECT *
from retail_sales_dataset
WHERE date >= '2023-05-01'
AND date < '2023-06-01'
order by date;

WITH may_revenue as (
  SELECT sum(total_amount) as revenue4day, date
  FROM retail_sales_dataset
  WHERE date >= '2023-05-01'
  AND date < '2023-06-01'
  GROUP By date),
  may_no_ols as (
  SELECT sum(total_amount) as revenue_no_ols, date
  FROM retail_sales_dataset
  WHERE date >= '2023-05-01'
    AND date < '2023-06-01'
    and date Not in ('2023-05-08', '2023-05-16', '2023-05-23')
  GROUP By date)
 
 select avg(revenue4day), avg(revenue_no_ols)
 	from may_revenue
    left join may_no_ols
    on may_revenue.date = may_no_ols.date;

SELECT date, sum(total_amount) as 'Daily Revenue($)'
from retail_sales_dataset
WHERE date >= '2023-05-01'
AND date < '2023-06-01'
GROUP By date
order by date;