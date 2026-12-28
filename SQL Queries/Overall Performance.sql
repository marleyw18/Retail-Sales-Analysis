SELECT SUM(total_amount) as 'Total Sales Revenue', 
AVG(total_amount) as 'Average Transaction Amount',
count(transaction_id) as '# of Transactions',
max(total_amount) as 'Largest Transaction ($)', 
min(total_amount) as 'Smallest Transaction ($)',
SUM(quantity) AS 'Total Units Sold',
avg(age) AS 'Average Customer Age'
FROM retail_sales_dataset;

SELECT product_category as 'Product Category', 
sum(quantity) as '# of Units Purchased',
SUM(total_amount) As 'Sales Revenue By Category'
FROM retail_sales_dataset
group By product_category;



