create database sql_project;
use sql_project;
select * from sql_project.pizzas;
select * from sql_project.pizza_types;
select * from sql_project.order_details;
select * from sql_project.orders;
create table orders (
order_id int not null,
order_date date not null,
order_time time not null,
primary key (order_id)
);
create table order_details (
order_details_id int not null,
order_id int not null,
pizza_id text not null,
quantity int not null,
primary key (order_details_id)
);
-- Basic:
-- 1. Retrieve the total number of orders placed.
select
count(order_id) as total_orders 
from orders;
-- 2. Calculate the total revenue generated from pizza sales
select piz.pizza_id,
sum(piz.price * od.quantity) as total_revenue
from pizzas piz
join order_details od on piz.pizza_id = od.pizza_id
group by piz.pizza_id;
-- 3Identify the highest-priced pizza.
select pizza_id,price
from pizzas
order by price desc
limit 5;
-- 4.Identify the most common pizza size ordered.
select piz.size,
count(*) as order_count
from  order_details od
join pizzas piz on od.pizza_id = piz.pizza_id 
group by piz.size
order by order_count
limit 5;

--  5. List the top 5 most ordered pizza types along with their quantities.
select od.pizza_id ,
sum(od.quantity) as total_quantity
from order_details od
join pizzas piz on od.pizza_id = piz.pizza_id
group by od.pizza_id 
order by total_quantity desc
limit 5;
-- Intermediate:
-- 1.  Join the necessary tables to find the total quantity of each pizza category ordered.
select pt.category,
       sum(od.quantity) as total_quantity
from order_details od
join pizzas p on od.pizza_id = p.pizza_id
join pizza_types pt on p.pizza_type_id = pt.pizza_type_id
group by pt.category
order by total_quantity desc;

-- 2. Determine the distribution of orders by hour of the day.
select hour(order_time) as order_hour,
       count(*) as total_orders
from orders
group by hour(order_time)
order by order_hour;

-- 3.Join relevant tables to find the category-wise distribution of pizzas.
select pt.category,
       count(p.pizza_id) as pizza_count
from pizzas p
join pizza_types pt on p.pizza_type_id = pt.pizza_type_id
group by pt.category
order by pizza_count desc;
-- 4. Group the orders by date and calculate the average number of pizzas ordered per day.
select round(avg(daily_pizza_count), 2) as avg_pizzas_per_day
from (
    select o.order_date,
           sum(od.quantity) as daily_pizza_count
    from orders o
    join order_details od on o.order_id = od.order_id
    group by o.order_date
) as daily_summary;
-- 5.Determine the top 3 most ordered pizza types based on revenue
 select pt.name as pizza_type,
       round(sum(p.price * od.quantity), 2) as total_revenue
from order_details od
join pizzas p on od.pizza_id = p.pizza_id
join pizza_types pt on p.pizza_type_id = pt.pizza_type_id
group by pt.name
order by total_revenue desc
limit 3;
      
