SELECT gender as 'Gender', 
count(gender) as 'Count',
AVG(total_amount) as 'Average Transaction Amount'
from retail_sales_dataset
GROUP By gender;

SELECT product_category as 'Top Female Category', 

sum(total_amount) as 'Total Revenue'
FROM retail_sales_dataset
WHERE gender = 'Female'
GROUP BY product_category
ORDER by sum(total_amount) desc
LIMIT 1;
SELECT product_category as 'Top Male Category', sum(total_amount) as 'Total Revenue'
FROM retail_sales_dataset
WHERE gender = 'Male'
GROUP BY product_category
ORDER by sum(total_amount) desc
LIMIT 1;

SELECT product_category as 'Categories Amongst 18-25 Age Group', 
sum(quantity) as '# of Units Purchased',
sum(total_amount) as 'Revenue'
FROM retail_sales_dataset
Where age BETWEEN 18 and 25
GROUP by product_category
order by count(transaction_id) desc;

Select 
	case 
		WHEN age < 18 then 'Under 18'
        when age between 18 and 25 then '18-25'
        when age between 26 and 35 then '26-35'
        when age BETWEEN 36 and 45 then '36-45'
    end as 'Age Group',
   'Age Group'
  from retail_sales_dataset
  group by 'Age Group';
	