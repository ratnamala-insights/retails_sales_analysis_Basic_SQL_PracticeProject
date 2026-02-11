CREATE DATABASE Retailanalysis;
USE Retailanalysis;

--Create table SCHEMA--

CREATE TABLE retail_sales
				(
				transactions_id INT PRIMARY KEY,
				sale_date DATE,
				sale_time TIME,
				customer_id INT,
				gender VARCHAR(15),
				age INT,
				category VARCHAR(15),--=MAX(LEN(RANGE))
				quantiy INT,
				price_per_unit FLOAT,
				cogs FLOAT,
				total_sale FLOAT
				);

--Check if table is created
SELECT * FROM retail_sales;

--Import data in this schema
--As importing table is not available in this version, we will drop the table & directly inport the flat file

DROP TABLE retail_sales;

--Now import the csv file in the dtbs

SELECT * FROM retail_sales;

Select count(*) as Total_rows from retail_sales;

--Check if Transactions_id column is having any nulls?

Select * from retail_sales
where transactions_id is null;

--Check for all the columns

Select * from retail_sales
where 
	transactions_id is null
	OR
	sale_date is null
	OR
	sale_time is null
	OR
	customer_id is null
	OR
	gender	is null
	OR
    category is null	
	OR
	quantiy	is null
	OR
	price_per_unit is null	
	OR
	cogs is null	
	OR
	total_sale is null;

--Delete the rows which have null values

DELETE from retail_sales
where 
	transactions_id is null
	OR
	sale_date is null
	OR
	sale_time is null
	OR
	customer_id is null
	OR
	gender	is null
	OR
    category is null	
	OR
	quantiy	is null
	OR
	price_per_unit is null	
	OR
	cogs is null	
	OR
	total_sale is null;

--Solve business Probles
--Data Exploration

--How Much total sales

Select sum(total_sale)
from retail_sales;

--How much total records we have?

Select count(*) from retail_sales;

--How many unique customers we have?

Select count(distinct(customer_id)) from retail_sales;

--How many categories we have?

Select distinct(category) from retail_sales;


----------------------
--Data Analysis 

--WSq to retrieve all columns for sales made on '2022-11-05'

Select * from retail_sales
where sale_date = '2022-11-05';

--wsq to retrieve all transactions where the category is 'clothing' and the quantity sold is more than 4 in the month of Non 2022

Select * from retail_sales
where category = 'Clothing' and quantiy >= 4 and year(sale_date) = 2022 and Month(sale_date) = 11;

--wsq to calculate total sales for each category

Select category, sum(total_sale), count(total_sale)
from retail_sales
group by category
order by sum(total_sale) desc;

--wsq to find the average age of customers who purchased items from the 'Beauty' category

Select category, avg(age)
from retail_sales
where category = 'Beauty'
group by category;

--wsq to find all transactions where the total_sale is greater than 1000

Select * from retail_sales
where total_sale > 1000;

--wsq to find total number of transactions made by each gender in each category

Select gender, category, count(transactions_id)
from retail_sales
group by gender, category
order by count(transactions_id);

--wsq to calculate the average sale for each month. Find out the best selling month  in eacch year.


Select sale_year,sale_month,Avg_sales 
from
(
	Select year(sale_date) as 'sale_year', 
	month(sale_date) as 'sale_month', 
	Round(avg(total_sale),2) as 'Avg_Sales',
	Rank() over(Partition by year(sale_date) ORDER by avg(total_sale) desc) as Ranks 
	from retail_sales
	group by 
	year(sale_date),
	month(sale_date)	
) as t1
where Ranks = 1;


--wsq to find the top 5 customers based on the highest total sales

 Select Top 5 Customer_id, sum(total_sale)
from retail_sales
group by Customer_id
Order by sum(total_sale) desc;

--wsq to find the unique customers who purchased items from each category

Select category, count(distinct(customer_id))

from retail_sales
Group by Category;

--Wsq create each shift and number of orders(Example Morning <= 12, Afternoon between 12 & 17, evening >17)
With Hourly_sale
As
(
Select *,
		case
			When datepart(Hour,sale_time) < 12  Then 'Morning'
			When datepart(Hour,sale_time) Between 12 and 17 then 'Afternoon'
			Else 'Evening'
	End as 'shift'
from retail_sales
)
select Shift,count(Total_sale)
from Hourly_sale
group by Shift

--or

SELECT
    shift_name,
    COUNT(*) AS total_sales
FROM (
    SELECT *,
           CASE
               WHEN DATEPART(HOUR, sale_time) < 12 THEN 'Morning'
               WHEN DATEPART(HOUR, sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
               ELSE 'Evening'
           END AS shift_name
    FROM retail_sales
) t
GROUP BY shift_name;



