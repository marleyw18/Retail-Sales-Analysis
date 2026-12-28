SELECT *
from retail_sales_dataset
WHERE date >= '2023-09-01'
AND date < '2023-10-01'
order by date;

WITH sep_revenue as (
  SELECT sum(total_amount) as revenue4day
  FROM retail_sales_dataset
  WHERE date >= '2023-09-01'
  AND date < '2023-10-01'
  GROUP By date)
 select avg(revenue4day) as 'September average daily revenue'
 	FROM sep_revenue;

SELECT date, sum(total_amount) as 'Daily Revenue($)'
from retail_sales_dataset
WHERE date >= '2023-09-01'
AND date < '2023-10-01'
GROUP by date
order by date;
