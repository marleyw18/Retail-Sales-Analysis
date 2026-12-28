SELECT *
from retail_sales_dataset
WHERE date >= '2023-05-01'
AND date < '2023-06-01'
order by date;

SELECT date, sum(total_amount) as 'Daily Revenue($)'
from retail_sales_dataset
WHERE date >= '2023-05-01'
AND date < '2023-06-01'
GROUP By date
order by date;

SELECT *
from retail_sales_dataset
WHERE date >= '2023-09-01'
AND date < '2023-10-01'
order by date;

SELECT date, sum(total_amount) as 'Daily Revenue($)'
from retail_sales_dataset
WHERE date >= '2023-09-01'
AND date < '2023-10-01'
GROUP by date
order by date;
