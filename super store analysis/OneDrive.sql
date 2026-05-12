create schema final_project
use final_project

create table customers (
    customer_id int,
    name varchar(50),
    city varchar(50),
    email varchar(100),
    signup_date date
);

insert into customers values
(1,'Arun','Chennai','arun@gmail.com','2023-01-10'),
(2,'Priya','Coimbatore','priya@gmail.com','2023-02-15'),
(3,'Karthik','Madurai',null,'2023-03-12'),
(4,'Divya','Chennai','divya@gmail.com','2023-04-01'),
(5,'Vijay','Salem','vijay@gmail.com','2023-05-20'),
(6,'Anu','Chennai','anu@gmail.com','2023-06-10'),
(7,'Ravi','Coimbatore','ravi@gmail.com','2023-07-01'),
(8,'Sneha','Madurai','sneha@gmail.com','2023-08-05'),
(9,'Manoj','Erode','manoj@gmail.com','2023-09-01'),
(10,'Keerthi','Trichy','keerthi@gmail.com','2023-09-05'),
(11,'Suresh','Chennai','suresh@gmail.com','2023-09-10'),
(12,'Lakshmi','Salem','lakshmi@gmail.com','2023-09-12'),
(13,'Dinesh','Madurai',null,'2023-09-15'),
(14,'Pooja','Coimbatore','pooja@gmail.com','2023-09-18'),
(15,'Ajay','Erode','ajay@gmail.com','2023-09-20'),
(16,'Nisha','Trichy','nisha@gmail.com','2023-09-25'),
(17,'Harish','Chennai','harish@gmail.com','2023-09-28'),
(18,'Kavya','Salem','kavya@gmail.com','2023-10-01');

create table employees (
    employee_id int,
    name varchar(50),
    department varchar(50),
    salary int
);

insert into employees values
(1,'Raj','Sales',40000),
(2,'Meena','Sales',45000),
(3,'John','Support',35000),
(4,'Kumar','Sales',50000),
(5,'Arvind','Support',38000),
(6,'Deepa','HR',42000),
(7,'Vikram','Sales',47000),
(8,'Shalini','Support',36000),
(9,'Prakash','HR',41000),
(10,'Renu','Sales',48000),
(11,'Gokul','Support',39000),
(12,'Anitha','HR',43000),
(13,'Saravanan','Sales',52000),
(14,'Bala','Support',37000);

create table products (
    product_id int,
    product_name varchar(100) ,
    category varchar(50),
    price int
);

insert into products values
(101,'Laptop','Electronics',50000),
(102,'Phone','Electronics',20000),
(103,'Shoes','Fashion',3000),
(104,'Watch','Accessories',5000),
(105,'Bag','Fashion',1500),
(106,'Tablet','Electronics',30000),
(107,'Headphones','Electronics',2000),
(108,'Keyboard','Electronics',1500),
(109,'Mouse','Electronics',800),
(110,'Charger','Electronics',1200),
(111,'T-Shirt','Fashion',1000),
(112,'Jeans','Fashion',2500),
(113,'Sunglasses','Accessories',2000),
(114,'Backpack','Fashion',1800),
(115,'Smart TV','Electronics',40000),
(116,'Power Bank','Electronics',1500),
(117,'Earbuds','Electronics',2500);

create table orders (
    order_id int ,
    customer_id int,
    employee_id int,
    order_date date
);

insert into orders values
(1001,1,1,'2023-06-01'),
(1002,2,2,'2023-06-02'),
(1003,1,1,'2023-06-03'),
(1004,3,3,'2023-06-10'),
(1005,4,2,'2023-06-12'),
(1006,5,4,'2023-07-01'),
(1007,6,1,'2023-07-02'),
(1008,7,2,'2023-07-10'),
(1009,8,3,'2023-08-01'),
(1010,1,1,'2023-08-05'),
(1011,9,5,'2023-09-02'),
(1012,10,6,'2023-09-06'),
(1013,11,7,'2023-09-11'),
(1014,12,8,'2023-09-13'),
(1015,13,9,'2023-09-16'),
(1016,14,10,'2023-09-19'),
(1017,15,11,'2023-09-21'),
(1018,16,12,'2023-09-26'),
(1019,17,13,'2023-09-29'),
(1020,18,14,'2023-10-02');

create table order_items (
    order_item_id int ,
    order_id int,
    product_id int,
    quantity int 
);

insert into order_items values
(1,1001,101,1),
(2,1001,103,2),
(3,1002,102,1),
(4,1003,104,1),
(5,1004,105,3),
(6,1005,101,1),
(7,1006,106,1),
(8,1007,107,2),
(9,1008,103,1),
(10,1009,102,2),
(11,1010,101,1),
(12,1010,102,1),
(13,1011,108,2),
(14,1012,109,1),
(15,1013,110,1),
(16,1014,111,3),
(17,1015,112,1),
(18,1016,113,2),
(19,1017,114,1),
(20,1018,115,1),
(21,1019,116,2),
(22,1020,117,1);

create table returnss (
    return_id int,
    order_id int,
    product_id int,
    return_date date
);

insert into returnss values
(1,1001,103,'2023-06-05'),
(2,1004,105,'2023-06-15'),
(3,1002,102,'2023-06-06'),
(4,1005,101,'2023-06-20'),
(5,1007,107,'2023-07-05'),
(6,1008,103,'2023-07-15'),
(7,1009,102,'2023-08-03'),
(8,1011,108,'2023-09-04'),
(9,1013,110,'2023-09-12'),
(10,1016,113,'2023-09-22'),
(11,1018,115,'2023-09-30'),
(12,1020,117,'2023-10-05');

CREATE TABLE order_audit (
    audit_id INT,
    order_id INT,
    action VARCHAR(50),
    action_time DATETIME
);

REAL BUSINESS PROBLEMS

1
select name,count(order_id) 
as order_count,sum(quantity*price) as total_sale
from customers as c left join
orders as o using(customer_id)
left join order_items as oi using(order_id)
left join products as p using(product_id)
 group by name order by total_sale 
desc limit 5

2
select name,count(order_id)
as order_count from customers 
left join orders using(customer_id)
group by name
having order_count is null

3
select name,order_id,order_date
from customers left join
orders using(customer_id)

4
select name,count(distinct product_name) 
as unique_product_count from 
customers left join orders using(customer_id)
left join order_items using(order_id)
left join products using(product_id)
group by name
having unique_product_count > 3

5
select product_name,count(order_id)
as frequent_product from
order_items left join products
using(product_id) group by product_name
order by frequent_product desc limit 1

6
select city,count(customer_id) as total_members
from customers group by city
limit 1

7
select name,sum(quantity*price) as total_sale
from customers left join orders using(customer_id) 
left join order_items using(order_id) left join 
products using(product_id) group by name
having total_sale > (select avg(quantity*price)
from  order_items left join products using(product_id))

8
select name,count(order_id) 
as order_counts from customers as c left join
orders as o using(customer_id)
left join order_items as oi using(order_id)
left join products as p using(product_id)
group by name 
having order_counts < 2

9
select name,product_name,order_date,
row_number()
over(partition by customer_id order by order_date desc)
as order_rank
from customers left join orders 
using(customer_id) left join
order_items using(order_id)
left join products using(product_id)
order by order_rank asc
where order_rank = 1****

10
select name,count(distinct category)
as multiple_count from customers as c left join
orders as o using(customer_id)
left join order_items as oi using(order_id)
left join products as p using(product_id)
group by name having multiple_count > 1

11
select name,max(order_date) 
as last_order_date from 
customers left join orders
using (customer_id) group by name
having last_order_date < current_date - interval 60 day 

12
select name,product_name,count(order_id)as repeat_product
from customers left join orders
using(customer_id) left join order_items
using(order_id) left join products 
using (product_id) group by name,product_name
having repeat_product > 1

13
select name,sum(quantity*price) as total_spend
from customers left join orders
using(customer_id) left join order_items
using(order_id) left join products 
using (product_id) group by name
having total_spend > 50000

14
select name,order_date 
from customers left join orders
using(customer_id) left join order_items
using(order_id) left join products 
using (product_id)*****

15
select name,count(category) as category_count 
from customers left join orders
using(customer_id) left join order_items
using(order_id) left join products 
using (product_id) group by name
having count(distinct category) = 1

JOINS-BASED SCENARIOS

16
select order_id,name,quantity,price
from customers left join orders
using(customer_id) left join order_items
using(order_id) left join products 
using (product_id)

17
select order_id,count(order_item_id)
as items_count from orders left join
order_items using(order_id)
group by order_id*****

18
select product_name,count(order_id)
as order_count
from customers left join orders
using(customer_id) left join order_items
using(order_id) left join products 
using (product_id) group by product_name
having order_count < 1

19
select product_name,price
from products where price > (select min(price)
from products )

20
select name,count(order_id) as orders_count
from employees left join orders
using(employee_id) group by name
order by orders_count desc limit 1

21
select order_id,name,department
from employees left join 
orders using(employee_id)
where department = "sales"

22
select name,product_name,city
from customers left join orders
using(customer_id) left join order_items
using(order_id) left join products 
using (product_id) where city = "chennai"

23
select order_id,count(distinct product_name)
as product_count
from customers left join orders
using(customer_id) left join order_items
using(order_id) left join products 
using (product_id) group by  order_id
having count(distinct product_name) > 1

24
select order_id,product_name
from customers left join orders
using(customer_id) left join order_items
using(order_id) left join products
using (product_id) group by  order_id******

25
select name from customers c
left join orders using(customer_id)
join order_items using(order_id)
group by  name
having count(distinct product_id) =
(select count(*) from products)

26
select name,count(category)
as category_count
from customers left join orders
using(customer_id) left join order_items
using(order_id) left join products 
using (product_id) group by  name
having category_count > 1

27
select order_id,sum(quantity*price)
as total_value
from customers left join orders
using(customer_id) left join order_items
using(order_id) left join products
using (product_id) group by order_id
having total_value > 100000

28
select p.*
from products p
left join order_items oi on p.product_id = oi.product_id
where oi.product_id is null

29
select distinct e.name
from employees e
join orders o on e.employee_id = o.employee_id
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
where p.category = 'Electronics'

30
select customer_id
from orders
group by customer_id
having count(distinct employee_id) > 1

AGGREGATION & ANALYTICS

31
select month(o.order_date) as month,
sum(oi.quantity * p.price) as revenue
from orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by month(o.order_date)
order by month

32
select o.customer_id,
avg(order_total) as avg_order_value
from (
    select o.order_id, o.customer_id,
    sum(oi.quantity * p.price) as order_total
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by o.order_id, o.customer_id
) t
group by customer_id

33
select p.product_name,
sum(oi.quantity) as total_sold
from order_items oi
join products p on oi.product_id = p.product_id
group by p.product_name
order by total_sold desc
limit 3

34
select p.product_name,
sum(oi.quantity) as total_sold
from order_items oi
join products p on oi.product_id = p.product_id
group by p.product_name
order by total_sold asc
limit 1

35
select p.category,
sum(oi.quantity * p.price) as revenue,
round(
    sum(oi.quantity * p.price) * 100 /
    (select sum(oi2.quantity * p2.price)
     from order_items oi2
     join products p2 on oi2.product_id = p2.product_id)
,2) as percentage
from order_items oi
join products p on oi.product_id = p.product_id
group by p.category

36
select customer_id, total_spent
from (
    select customer_id, total_spent,
    sum(total_spent) over(order by total_spent desc) as running_total,
    sum(total_spent) over() as overall_total
    from (
        select o.customer_id,
        sum(oi.quantity * p.price) as total_spent
        from orders o
        join order_items oi on o.order_id = oi.order_id
        join products p on oi.product_id = p.product_id
        group by o.customer_id
    ) t1
) t2
where running_total <= 0.8 * overall_total;

37
select o.order_date,
sum(oi.quantity * p.price) as revenue
from orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.order_date
order by revenue desc
limit 1

38
select month,
revenue,
lag(revenue) over(order by month) as prev_revenue,
((revenue - lag(revenue) over(order by month)) /
 lag(revenue) over(order by month)) * 100 as growth_percent
from (select month(o.order_date) as month,
sum(oi.quantity * p.price) as revenue
from orders o join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by month(o.order_date) ) t

39
select customer_id,
avg(order_total) as avg_value
from (select o.order_id, o.customer_id,
sum(oi.quantity * p.price) as order_total
from orders o join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.order_id, o.customer_id) t
group by customer_id order by avg_value desc
limit 1

40
select p.category,
sum(oi.quantity * p.price) as revenue
from order_items oi
join products p on oi.product_id = p.product_id
group by p.category
order by revenue asc
limit 1

41
select c.city,
count(o.order_id) as total_orders
from customers c
join orders o on c.customer_id = o.customer_id
group by c.city

42
select customer_id,
count(order_id) as total_orders
from orders
group by customer_id
order by total_orders desc
limit 1

43
select p.product_name,
sum(oi.quantity) as total_sold
from order_items oi
join products p on oi.product_id = p.product_id
group by p.product_name
having total_sold < (select avg(total_sold)
from (select sum(quantity) as total_sold
from order_items group by product_id) t )

44
select avg(order_total) as median
from (select order_total,
row_number() over(order by order_total) as rn,
count(*) over() as total_rows
from (select o.order_id,
sum(oi.quantity * p.price) as order_total
from orders o join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.order_id) t1 ) t2
where rn in (floor((total_rows+1)/2), floor((total_rows+2)/2))

45
select o.order_date,
sum(oi.quantity * p.price) as daily_revenue,
sum(sum(oi.quantity * p.price)) over(order by o.order_date) as cumulative_revenue
from orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.order_date
order by o.order_date

SUBQUERIES & NESTED LOGIC

46
select customer_id, total_spent
from (select o.customer_id,
sum(oi.quantity * p.price) as total_spent
from orders o join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.customer_id) t

where total_spent > (
select avg(total_spent)
from (select o.customer_id,
sum(oi.quantity * p.price) as total_spent
from orders o join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.customer_id) x )

47
select * from products
where price > (select avg(price) from products)

48
select e.*
from employees e
where salary > (select avg(salary)
from employees where department = e.department)

49
select max(salary)
from employees
where salary < (select max(salary) from employees)

50
select *
from customers c
where exists (select 1
from orders o
where o.customer_id = c.customer_id)

51
select product_id
from order_items
group by product_id
having count(distinct order_id) > 1

52
select *
from customers c
where not exists (
    select 1
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    where o.customer_id = c.customer_id
    and p.category = 'Electronics'
)

53
select order_id, total_value
from (
    select o.order_id,
    sum(oi.quantity * p.price) as total_value
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by o.order_id
) t
where total_value > (
    select avg(total_value)
    from (
        select o.order_id,
        sum(oi.quantity * p.price) as total_value
        from orders o
        join order_items oi on o.order_id = oi.order_id
        join products p on oi.product_id = p.product_id
        group by o.order_id
    ) x
)

54
select *
from products p
where not exists (
    select 1
    from order_items oi
    where oi.product_id = p.product_id
)

55
select total_spent
from (
    select o.customer_id,
    sum(oi.quantity * p.price) as total_spent,
    dense_rank() over(order by sum(oi.quantity * p.price) desc) as rnk
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by o.customer_id
) t
where rnk = 2

56
select customer_id
from (
    select o.customer_id,
    o.order_date,
    sum(oi.quantity * p.price) as order_value,
    row_number() over(partition by o.customer_id order by o.order_date) as rn
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by o.order_id, o.customer_id, o.order_date
) t
where rn = 1
and order_value > (
    select avg(oi.quantity * p.price)
    from order_items oi
    join products p on oi.product_id = p.product_id
)

57
select *
from products p1
where price > all (
    select price
    from products p2
    where p2.category = p1.category
)

58
select customer_id
from (
    select o.customer_id,
    sum(oi.quantity * p.price) as total_spent
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by o.customer_id
) t
where total_spent = (
    select max(total_spent)
    from (
        select o.customer_id,
        sum(oi.quantity * p.price) as total_spent
        from orders o
        join order_items oi on o.order_id = oi.order_id
        join products p on oi.product_id = p.product_id
        group by o.customer_id
    ) x
)

59
select order_id
from (
    select o.order_id,
    sum(oi.quantity * p.price) as total_value
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by o.order_id
) t
where total_value = (
    select max(total_value)
    from (
        select o.order_id,
        sum(oi.quantity * p.price) as total_value
        from orders o
        join order_items oi on o.order_id = oi.order_id
        join products p on oi.product_id = p.product_id
        group by o.order_id
    ) x
)

60
select product_id
from (
    select product_id,
    sum(quantity) as total_qty
    from order_items
    group by product_id
) t
where total_qty = (
    select max(total_qty)
    from (
        select product_id,
        sum(quantity) as total_qty
        from order_items
        group by product_id
    ) x
)

WINDOW FUNCTIONS

61
select customer_id,
sum(oi.quantity * p.price) as total_spent,
rank() over(order by sum(oi.quantity * p.price) desc) as rnk
from orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by customer_id

62
select *
from (
    select p.category, p.product_name,
    sum(oi.quantity) as total_sold,
    dense_rank() over(partition by p.category order by sum(oi.quantity) desc) as rnk
    from order_items oi
    join products p on oi.product_id = p.product_id
    group by p.category, p.product_name
) t
where rnk <= 3

63
select order_id, order_date,
row_number() over(order by order_date) as rn
from orders

64
select o.order_date,
sum(oi.quantity * p.price) as daily_revenue,
sum(sum(oi.quantity * p.price)) over(order by o.order_date) as running_total
from orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.order_date

65
select order_id, order_value,
order_value - lag(order_value) over(order by order_id) as diff
from (
    select o.order_id,
    sum(oi.quantity * p.price) as order_value
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by o.order_id
) t

66
select *
from (
    select *,
    row_number() over(partition by customer_id, order_date order by order_id) as rn
    from orders
) t
where rn > 1

67
select *
from (
    select *,
    row_number() over(partition by customer_id order by order_date) as rn
    from orders
) t
where rn = 1

68
select *
from (
    select *,
    row_number() over(partition by customer_id order by order_date desc) as rn
    from orders
) t
where rn = 1

69
select o.order_date,
sum(oi.quantity * p.price) as daily_sales,
avg(sum(oi.quantity * p.price)) over(
    order by o.order_date
    rows between 2 preceding and current row
) as moving_avg
from orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.order_date

70
select employee_id,
count(*) as total_orders,
rank() over(order by count(*) desc) as rnk
from orders
group by employee_id

71
select customer_id, order_date,
datediff(order_date,
lag(order_date) over(partition by customer_id order by order_date)) as gap_days
from orders

72
select customer_id
from (
    select customer_id, order_date,
    sum(oi.quantity * p.price) as order_value,
    lag(sum(oi.quantity * p.price)) over(partition by customer_id order by order_date) as prev_value
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by o.order_id, customer_id, order_date
) t
where order_value > prev_value

73
select p.category, p.product_name,
sum(oi.quantity) as total_sold,
rank() over(partition by p.category order by sum(oi.quantity) desc) as rnk
from order_items oi
join products p on oi.product_id = p.product_id
group by p.category, p.product_name

74
select *
from (
    select o.customer_id, o.order_id,
    sum(oi.quantity * p.price) as order_value,
    dense_rank() over(partition by o.customer_id order by sum(oi.quantity * p.price) desc) as rnk
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by o.order_id, o.customer_id
) t
where rnk = 2

75
select *
from (
    select month(o.order_date) as month,
    p.category,
    sum(oi.quantity * p.price) as revenue,
    rank() over(partition by month(o.order_date) order by sum(oi.quantity * p.price) desc) as rnk
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by month(o.order_date), p.category
) t
where rnk = 1


DML


76
insert into customers (customer_id, name, city, email, signup_date) values
(19,'Rohit','Chennai','rohit@gmail.com','2023-10-10'),
(20,'Neha','Delhi','neha@gmail.com','2023-10-12')

77
update products
set price = price * 1.15
where category = 'Electronics'

78
delete from customers
where customer_id not in (
    select customer_id from orders
)

79
update employees e
join (
    select employee_id, count(*) as total_orders
    from orders
    group by employee_id
) t on e.employee_id = t.employee_id
set e.salary = e.salary + (t.total_orders * 1000)

80
start transaction;
insert into orders values (1021,1,1,'2023-10-10');

rollback;
commit;

81
delete from orders
where order_id in (
    select order_id from (
        select order_id,
        row_number() over(partition by customer_id, order_date order by order_id) as rn
        from orders
    ) t
    where rn > 1
)

82
update products p
join order_items oi on p.product_id = oi.product_id
set p.price = p.price + 100
where oi.quantity > 2

83
insert into products
select *
from temp_products

84
start transaction
update products set price = price * 2

rollback;

85
delete from customers
truncate table customers


DDL & CONSTRAINTS


86
create table orders_new (
    order_id int primary key,
    customer_id int,
    employee_id int,
    order_date date,
    unique (order_id),
    foreign key (customer_id) references customers(customer_id),
    foreign key (employee_id) references employees(employee_id)
)


87
alter table customers
modify email varchar(100) not null

88
alter table products
modify price decimal(10,2)

89
create table order_items_new (
    order_id int,
    product_id int,
    quantity int,
    primary key (order_id, product_id)
)

90
alter table orders
add constraint fk_customer
foreign key (customer_id)
references customers(customer_id)
on delete cascade

91
alter table customers
drop column email

92
insert into orders values (1001,1,1,'2023-06-01')


VIEWS & INDEXES


93
create view high_value_customers as
select o.customer_id,
sum(oi.quantity * p.price) as total_spent
from orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.customer_id
having total_spent > 50000

94
create index idx_orders_customer
on orders(customer_id)

96
create index idx_orders_customer_date
on orders(customer_id, order_date)

select * 
from orders 
where customer_id = 1 
and order_date > '2023-06-01'


STORED PROCEDURES & FUNCTIONS


97
delimiter $$

create procedure get_customer_orders(in cust_id int)
begin
    select o.order_id, o.order_date,
    p.product_name, oi.quantity,
    (oi.quantity * p.price) as total_price
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    where o.customer_id = cust_id;
end $$

delimiter ;

call get_customer_orders(1)


98
delimiter $$

create function get_total_revenue()
returns int
deterministic
begin
    declare total int;

    select sum(oi.quantity * p.price)
    into total
    from order_items oi
    join products p on oi.product_id = p.product_id;

    return total;
end $$

delimiter ;

select get_total_revenue();


TRIGGERS & EVENTS + IMPORT/EXPORT


99
delimiter $$

create trigger after_order_insert
after insert on orders
for each row
begin
    insert into order_audit (audit_id, order_id, action, action_time)
    values (null, new.order_id, 'insert', now());
end $$

delimiter ;

100
import/export strategy


CUSTOMER & REVENUE ANALYSIS

1
select o.customer_id,
sum(oi.quantity * p.price) as total_spent
from orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.customer_id
order by total_spent desc
limit 3

2
select o.customer_id,
sum(oi.quantity * p.price) as total_spent
from orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.customer_id
order by total_spent desc
limit 3

3
select customer_id,
avg(order_total) as aov
from (
    select o.order_id, o.customer_id,
    sum(oi.quantity * p.price) as order_total
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by o.order_id, o.customer_id
) t
group by customer_id

4
select sum(oi.quantity * p.price) as revenue
from customers c
join orders o on c.customer_id = o.customer_id
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
where c.city = 'Chennai'

5
select customer_id,
count(order_id) as total_orders
from orders
group by customer_id
order by total_orders desc
limit 1

6
select c.customer_id
from customers c
left join orders o 
on c.customer_id = o.customer_id
and o.order_date <= date_add(c.signup_date, interval 30 day)
where o.order_id is null

7
select customer_id
from orders
where month(order_date) in (6,7)
group by customer_id
having count(distinct month(order_date)) = 2

PRODUCT ANALYSIS

8
select p.product_name,
sum(oi.quantity) as total_sold
from order_items oi
join products p on oi.product_id = p.product_id
group by p.product_name
order by total_sold desc
limit 1

9
select customer_id,
max(order_date) as latest_order
from orders
group by customer_id;

10
select p.*
from products p
left join order_items oi on p.product_id = oi.product_id
where oi.product_id is null

11
select p.product_name,
sum(oi.quantity * p.price) as revenue
from order_items oi
join products p on oi.product_id = p.product_id
group by p.product_name
order by revenue desc
limit 1

12
select p.product_name, p.price,
avg(p.price) over() as avg_price
from products p
where p.category = 'Electronics'

13
select p.product_name,
sum(oi.quantity) as total_qty,
sum(oi.quantity * p.price) as revenue
from order_items oi
join products p on oi.product_id = p.product_id
group by p.product_name

14
select customer_id
from orders
group by customer_id
having count(distinct month(order_date)) = (
select count(distinct month(order_date)) from orders)

15
select o.order_date,
sum(oi.quantity * p.price) as total_sales
from orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.order_date

16
select customer_id,
min(order_date) as first_order,
max(order_date) as latest_order
from orders
group by customer_id

17
select order_id
from order_items
group by order_id
having count(distinct product_id) >= 2

18
select month(order_date) as month,
count(*) as total_orders
from orders
group by month(order_date)

19
select order_id, total_value
from (
    select o.order_id,
    sum(oi.quantity * p.price) as total_value
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by o.order_id
) t
order by total_value desc
limit 1

EMPLOYEE PERFORMANCE

20
select employee_id,
count(order_id) as total_orders
from orders
group by employee_id

21
select o.employee_id,
sum(oi.quantity * p.price) as revenue
from orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.employee_id

22
select employee_id, revenue
from (
    select o.employee_id,
    sum(oi.quantity * p.price) as revenue
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by o.employee_id
) t
order by revenue desc
limit 1

23
select e.employee_id,
e.salary,
count(o.order_id) as total_orders
from employees e
left join orders o on e.employee_id = o.employee_id
where e.department = 'Sales'
group by e.employee_id, e.salary

24
select oi1.product_id, oi2.product_id, count(*) as freq
from order_items oi1
join order_items oi2 
on oi1.order_id = oi2.order_id
and oi1.product_id < oi2.product_id
group by oi1.product_id, oi2.product_id
order by freq desc

RETURNS ANALYSIS

25
select 
    sum(r_qty) * 1.0 / sum(s_qty) as return_rate
from (
    select sum(oi.quantity) as s_qty,
           sum(case when r.product_id is not null then oi.quantity else 0 end) as r_qty
    from order_items oi
    left join returns r 
    on oi.order_id = r.order_id 
    and oi.product_id = r.product_id
) t
    
26
select p.product_name,
count(*) as return_count
from returns r
join products p on r.product_id = p.product_id
group by p.product_name
order by return_count desc
limit 1

27
select sum(oi.quantity * p.price) as revenue_loss
from returns r
join order_items oi 
on r.order_id = oi.order_id 
and r.product_id = oi.product_id
join products p on oi.product_id = p.product_id

28
select o.customer_id,
count(r.return_id) as total_returns
from returns r
join orders o on r.order_id = o.order_id
group by o.customer_id

29
select o.customer_id
from returns r
join orders o on r.order_id = o.order_id
group by o.customer_id
having count(distinct o.order_id) > 1

ADVANCED JOINS & SUBQUERIES

30
select customer_id
from (
    select o.customer_id,
    sum(oi.quantity * p.price) as total_spent
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by o.customer_id
) t
where total_spent = (
select max(total_spent)
from (select o.customer_id,
sum(oi.quantity * p.price) as total_spent
from orders o join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.customer_id) x )

31
select max(salary)
from employees
where salary < (select max(salary) from employees)

32
select o.customer_id, oi.product_id
from orders o
join order_items oi on o.order_id = oi.order_id
group by o.customer_id, oi.product_id
having count(*) > 1

33
select product_id
from order_items oi
join orders o on oi.order_id = o.order_id
group by product_id
having count(distinct o.customer_id) = (
    select count(*) from customers
)

34
select o.*
from orders o
left join returns r on o.order_id = r.order_id
where r.order_id is null

WINDOW FUNCTIONS (ADVANCED)

35
select customer_id, order_date,
sum(order_value) over(partition by customer_id order by order_date) as running_total
from (
    select o.customer_id, o.order_date,
    sum(oi.quantity * p.price) as order_value
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by o.order_id, o.customer_id, o.order_date
) t

36
select customer_id, total_spent,
rank() over(order by total_spent desc) as rnk
from (
    select o.customer_id,
    sum(oi.quantity * p.price) as total_spent
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by o.customer_id
) t

37
select product_id, total_qty,
dense_rank() over(order by total_qty desc) as rnk
from (
    select product_id,
    sum(quantity) as total_qty
    from order_items
    group by product_id
) t

38
select employee_id,
count(*) as total_orders,
row_number() over(order by count(*) desc) as rn
from orders
group by employee_id

39
select month,
revenue,
lag(revenue) over(order by month) as prev_revenue,
revenue - lag(revenue) over(order by month) as diff
from (
    select month(o.order_date) as month,
    sum(oi.quantity * p.price) as revenue
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by month(o.order_date)
) t

REAL-TIME BUSINESS SCENARIOS

40
select customer_id
from orders
group by customer_id
having max(order_date) < date_sub(curdate(), interval 30 day)

41
select 
sum(case when order_count = 1 then 1 else 0 end) as new_customers,
sum(case when order_count > 1 then 1 else 0 end) as repeat_customers
from (
    select customer_id, count(*) as order_count
    from orders
    group by customer_id
) t

42
select 
sum(case when order_count = 1 then 1 else 0 end) as new_customers,
sum(case when order_count > 1 then 1 else 0 end) as repeat_customers
from (
    select customer_id, count(*) as order_count
    from orders
    group by customer_id
) t

43
select o.customer_id,
sum(oi.quantity * p.price) as total_spent
from orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.customer_id
having total_spent > 50000

44
select p2.product_name, count(*) as freq
from order_items oi1
join products p1 on oi1.product_id = p1.product_id
join order_items oi2 on oi1.order_id = oi2.order_id
join products p2 on oi2.product_id = p2.product_id
where p1.product_name = 'Laptop'
and p2.product_name != 'Laptop'
group by p2.product_name
order by freq desc

45
select o.order_date,
sum(oi.quantity * p.price) as revenue
from orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.order_date
order by revenue desc
limit 1

46
select o.order_id
from orders o
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by o.order_id
having count(distinct case 
    when p.category in ('Electronics','Fashion') 
    then p.category end) = 2;

47
select oi1.product_id, oi2.product_id, count(*) as freq
from order_items oi1
join order_items oi2 
on oi1.order_id = oi2.order_id 
and oi1.product_id < oi2.product_id
group by oi1.product_id, oi2.product_id
order by freq desc

48
select month,
revenue,
lag(revenue) over(order by month) as prev_revenue,
((revenue - lag(revenue) over(order by month)) /
 lag(revenue) over(order by month)) * 100 as growth
from (
    select month(o.order_date) as month,
    sum(oi.quantity * p.price) as revenue
    from orders o
    join order_items oi on o.order_id = oi.order_id
    join products p on oi.product_id = p.product_id
    group by month(o.order_date)
) t

49
select customer_id, total_spent
from (
    select customer_id, total_spent,
    ntile(5) over(order by total_spent desc) as grp
    from (
        select o.customer_id,
        sum(oi.quantity * p.price) as total_spent
        from orders o
        join order_items oi on o.order_id = oi.order_id
        join products p on oi.product_id = p.product_id
        group by o.customer_id
    ) t1
) t2
where grp = 1

50
delimiter $$

create trigger log_order_insert
after insert on orders
for each row
begin
    insert into order_audit (audit_id, order_id, action, action_time)
    values (null, new.order_id, 'insert', now());
end $$

delimiter ;

BONUS — INTERVIEW TRICK

51
select sum(oi.quantity * coalesce(p.price, 0)) as revenue
from order_items oi
left join products p on oi.product_id = p.product_id

52
select customer_id, order_date, count(*) as cnt
from orders
group by customer_id, order_date
having count(*) > 1

53
select *
from customers c
where signup_date >= date_sub(curdate(), interval 30 day)
and not exists (
    select 1
    from orders o
    where o.customer_id = c.customer_id
)

54
select *
from products p1
where price > (
    select avg(price)
    from products p2
    where p1.category = p2.category
)

55
select oi.*
from order_items oi
left join products p on oi.product_id = p.product_id
where p.product_id is null
