select * from pizza_sales;

select SUM(total_price) AS Total_Revenue from pizza_sales;

select datename(dw,order_date) as order_day ,count(distinct order_id) as total_orders
from pizza_sales
group by datename(dw,order_date)

select datepart(hour,order_time) as order_hours,count(distinct order_id) as total_orders  
from pizza_sales 
group by datepart(hour,order_time)
order by datepart(hour,order_time)

select pizza_category,sum(total_price) as total_sales,sum(total_price)*100/(select sum(total_price) from pizza_sales
where month(order_date)=1) as PCT 
from pizza_sales
where month(order_date)=1
group by pizza_category

select pizza_size,cast(sum(total_price) as decimal(10,2)) as total_sales,cast(sum(total_price)*100/(select sum(total_price) 
from pizza_sales 
where month(order_date)=1) as decimal(10,2)) as PCT from pizza_sales
where month(order_date)=1 
group by pizza_size 
order by PCT

select pizza_size,cast(sum(total_price) as decimal(10,2)) as total_sales,cast(sum(total_price)*100/(select sum(total_price) 
from pizza_sales
where datepart(quarter,order_date)=1) as decimal(10,2)) as PCT from pizza_sales
where datepart(quarter,order_date)=1 group by pizza_size order by PCT

select pizza_category,sum(quantity) as total_pizzas_sold from pizza_sales group by pizza_category

select top 5 pizza_name, sum(quantity) as total_pizzas_sold from pizza_sales group by pizza_name order by sum(quantity)  desc


select top 5 pizza_name, sum(quantity) as total_pizzas_sold from pizza_sales group by pizza_name order by sum(quantity) asc

select top 5 pizza_name, sum(quantity) as total_pizzas_sold from pizza_sales where month(order_date)=8 group by pizza_name order by sum(quantity) asc
