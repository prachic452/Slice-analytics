create database pizzas;
use  pizzas; 
select sum(total_price) as total_revenue from pizzas.pizza_sales;
select sum(total_price)/count(distinct order_id) as avg_value from pizzas.pizza_sales;
select sum(quantity) as total_pizza from pizzas.pizza_sales;
select count( distinct order_id) from pizzas.pizza_sales;
select sum(quantity)/count(distinct order_id) from pizzas.pizza_sales;

select dayname (str_to_date(order_date,'%d-%m-%Y'))as day,count(distinct order_id) as orders
from pizzas.pizza_sales
group by day
order by orders desc;

select monthname(str_to_date(order_date,'%d-%m-%Y'))as month,count(distinct order_id) as orders
from pizzas.pizza_sales
group by month
order by orders desc;

select pizza_category,sum(total_price)
from pizzas.pizza_sales
group by pizza_category;

select pizza_category, sum(total_price) as total_sales,sum(total_price)*100/ (select sum(total_price) from pizzas.pizza_sales) as percentage
from pizzas.pizza_sales
group by pizza_category;

select pizza_category, sum(total_price) as total_sales,sum(total_price)*100/ (select sum(total_price) from pizzas.pizza_sales 
where month (str_to_date(order_date,'%d-%m-%Y')) = 1) as percentage
from pizzas.pizza_sales
where month (str_to_date(order_date,'%d-%m-%Y')) = 1
group by pizza_category;

select pizza_size,  cast(sum(total_price)*100 / (select sum(total_price) from pizzas.pizza_sales 
WHERE MONTH (STR_TO_DATE(ORDER_DATE,'%d-%m-%Y')) =1)  AS DECIMAL(10,2)) as percentage
from pizzas.pizza_sales
WHERE MONTH (STR_TO_DATE(ORDER_DATE,'%d-%m-%Y')) =1
group by pizza_size;

select  pizza_name, sum(total_price) as tp,sum(quantity) as q ,sum(order_id) as n
from pizzas.pizza_sales
group by pizza_name
order by tp,q,n desc limit 5;

select  pizza_name, sum(total_price) as tp
from pizzas.pizza_sales
group by pizza_name
order by tp desc limit 5;

select  pizza_name, sum(quantity) as total
from pizzas.pizza_sales
group by pizza_name
order by total desc limit 5;

select  pizza_name, sum(quantity) as total
from pizzas.pizza_sales
group by pizza_name
order by total  limit 5;

select  pizza_name, count(distinct order_id) as num
from pizzas.pizza_sales
group by pizza_name
order by num desc limit 5;

select  pizza_name, count(distinct order_id) as num
from pizzas.pizza_sales
group by pizza_name
order by num  limit 5;









