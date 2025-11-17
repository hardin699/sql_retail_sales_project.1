--retail sales analysis


create table retail_sales(
transactions_id	int primary key  ,
sale_date date ,
sale_time time,
customer_id	int ,
gender varchar(20),
age int ,
category varchar(20) ,	
quantiy int ,
price_per_unit float ,
cogs float ,
total_sale float 
);

select * from retail_sales;


--data cleaning--

select * from retail_sales
where
transactions_id is null
or
sale_date is null
or
sale_time is null
or
customer_id is null

or

category is null
or
quantiy is null
or
price_per_unit is null
or
cogs is null 
or
total_sale is null;

delete from retail_sales
where transactions_id is null
or
sale_date is null
or
sale_time is null
or
customer_id is null

or

category is null
or
quantiy is null
or
price_per_unit is null
or
cogs is null 
or
total_sale is null;
select * from retail_sales;


delete from retail_sales 
where age is null;



--data exploration
--sales count--
select count(*) as sales_count from retail_sales;




--total unique customers--
select count( distinct customer_id) as total_customers from retail_sales;

--finding out total sale on prescribed dates/''
select * from retail_sales where sale_date ='2022-11-05';
select * from retail_sales;

--total sales in clothing category--
select category,sum(total_sale) from retail_sales
where category = 'Clothing' 
and to_char(sale_date,'yyyy-mm')= '2022-11'
group by category;




--total_sales by categories--
select  category,sum(total_sale ), sale_date from retail_sales group by category 


---

select * from retail_sales 
where category = 'Clothing'
and 
To_char(sale_date,'yyyy-mm') = '2022-11'
and 
quantiy >3;
group by 1;


--second highest salary --
select total_sale
from retail_sales
order by total_sale desc
limit 1 offset 1;


--highest sales over the years--


select 
extract (year from sale_date) as year,
extract (month from sale_date) as month,
sum(total_sale) as total_sales
from retail_sales
group by 1,2
order by sum(total_sale) desc;

--rank and the highest sales acc to year--

select 
extract (year from sale_date) as year,
extract (month from sale_date) as month,
sum(total_sale) as total_sales,
rank() over(partition by extract (year from sale_date)order by sum(total_sale) desc)
from retail_sales
group by 1,2;

--total sales by category--
select category,sum(total_sale) from retail_sales
group by category;

--total sales and total orders--
select category , sum(total_sale),
count(*) as total_order
from retail_sales
group by 1;

select* from retail_sales where category = 'beauty';


--finding out average age of customers who purchased beauty products--
select  AVG(age)
from retail_sales
where category = 'Beauty';



--finding out total_sales which is greater than 1000--
select * from retail_sales where total_sale>1000;



--finding out total no of transaction_id(transaction) made by each genders--
select category, count(transactions_id), gender 
from retail_sales
group by gender,category
order by 1;



--finding out highest sale in each month and year in descending order--
select 
extract(year from sale_date) as year,
extract(month from sale_date) as month,
avg(total_sale)
from retail_sales
group by 1,2
order by 1,3 desc;



---finding out highest sales in each month of every year--
select * from 
(
select 
extract (year from sale_date) as year,
extract (month from sale_date) as month,
avg(total_sale),
rank() over(partition by extract  (year from sale_date) order by avg(total_sale) desc)

from retail_sales
group by 1,2
) as t2
where rank = 1;
--order by 1,3 desc;


---finding out the top 5 customers depending upon the total_sale-- 

select customer_id,
gender, 
category,
sum(total_sale)
from retail_sales
group by customer_id,gender,category
order by sum(total_sale) desc
limit 5; 


--finding out the unique customers who purchased in each category--

select category, count(distinct (customer_id)) 
from retail_sales
group by 1;



--end of project---










