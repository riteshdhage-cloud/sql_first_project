create table info(
transactions_id int primary key,
sale_date	date,
sale_time time,
customer_id	int,
gender varchar(50),
age int,
category varchar(50),
quantiy	int,
price_per_unit float,
cogs	float,
total_sale float
);
select * from info;

-- show null values from data
select * from info
where transactions_id is null
or sale_date is null
or sale_time is null
or customer_id is null
or gender is null 
or age is null 
or category is null
or quantiy is null 
or price_per_unit is null 
or cogs is null 
or total_sale is null ;

-- Remove null values
delete from info 
where transactions_id is null
or sale_date is null
or sale_time is null
or customer_id is null
or gender is null 
or age is null 
or category is null
or quantiy is null 
or price_per_unit is null 
or cogs is null 
or total_sale is null ;

-- Data Exploration 

-- How many sale we have ?
select count(*) As total_sale from info;

--How many unique customer we have?
select count(DISTINCT(customer_id)) As Our_customer from info;

--How many category we have ?
select distinct(category) AS Total_category from info;

-- Data Anylysis & Business Problems
-- what is sales made on 2022-11-05?
select * from info
where sale_date = '2022-11-05'
order by total_sale desc;

/* write all transition when category is 'clothing' and quantity >10
in the months of Nov-2022 */

select * from info
where category = 'Clothing' and quantiy>3
and to_char(sale_date,'yyyy-mm')='2022-11'
order by category;

-- what is a total sales of each category
select category, 
sum(total_sale)AS total_revenu,
count(*) AS total_order from info
group by category;

-- To find the avg age of customer who buy the 'beauty' product from category
select category, 
		Round(avg(age), 2) from info
where 
	category= 'Beauty'
group by category;

-- Find all transtion where total sale is greater then 1000
select * from info
where total_sale >1000 order by total_sale desc;

--Find the total no of transaction_id made by each gender in each category

select category,
		gender,
		count(*) AS total_transaction
from info
group by category , gender
order by gender;

-- calculate avg sale of each months and find the best selling months in each year

select years,months,total_sale from(
select
	extract (months from sale_date) AS months,
		extract (year from sale_date) AS years,
		avg(total_sale) AS total_sale,
		rank() over(partition by extract (year from sale_date) order by avg(total_sale) desc) AS Top
from info
group by 1,2
)
where top=1 

-- To find the top 5 customer based on highest total sales

select customer_id,
		sum(total_sale)as total_sale  from info
group by customer_id
order by sum(total_sale) desc limit 5;

-- Find the no. of unique customer that purches item from each category

select category,
		count (distinct customer_id)AS customers
from info
group by 1
order by 2 asc;

--create shift and order (morning<=12) afternoon between 12 and 17 , (evening>17)
with hourly_sale
as(
select *,
case
when extract (hour from sale_time)<=12 then 'Morning'
when extract (hour from sale_time) between 12 and 17 then 'afternoon'
else 'evening'
end AS shift
from info
order by sale_time desc
)
select shift,
count(*) from hourly_sale
group by shift;

