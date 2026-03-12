select * from orders
where customer_name like '_a_d%'

select * from orders where order_date  between '12-01-2020' and '12-31-2020'

select * from orders where ship_mode not in ('Standard Class','First Class') and ship_date >'11-30-2020'

select * from orders
where customer_name not like 'A%n'

select * from orders where profit <0

select * from orders where quantity <3 or profit = 0

select * from orders where region='South' and discount>0

select  top 5 * from orders where category='Furniture' order by sales desc

select  * from orders where category in('Furniture','Technology') and order_date between '01-01-2020' and '12-31-2020'

select  * from orders where  order_date between '01-01-2020' and '12-31-2020' and ship_date between '01-01-2021' and '12-31-2021'

select * from orders

update orders set city = null where order_id in ('CA-2020-161389' ,'US-2021-156909')
select * from orders where city is null

select category, sum(profit) as Total_Profit,min(order_date) as First_order_date,max(order_date) as Latest_order_date
from orders
group by category

select sub_category from orders
group by sub_category
having avg(profit)>max(profit)/2

select category,count(distinct product_id) as Total_product
from orders
group by category

select top 5 sub_category,sum(quantity) as Total_Quantity
from orders
where region='West'
group by sub_category
order by Total_Quantity desc



select student_id , marks
from exams
where subject in ('Physics','Chemistry')
group by student_id , marks
having count(1)=2

select region,ship_mode ,sum(sales) as total_sales
from orders
where order_date between '2020-01-01' and '2020-12-31'
group by region,ship_mode


----Day 5
select region,count(return_reason) as Total_Return
from orders o join returns r on o.order_id=r.order_id
group by region 


select category,sum(o.sales) as total_sales
from orders o
left join returns r on o.order_id=r.order_id
where r.order_id is null
group by category

select d.dep_name,avg(salary) as Avg_salary 
from dept d join employee e on d.dep_id=e.dept_id
group by dep_name

select d.dep_name,count(distinct salary) as Unique_salary_count
from employee e join dept d on e.dept_id=d.dep_id
group by d.dep_name
having count(distinct salary) =1
--another Approach
select d.dep_name
from employee e
inner join dept d on e.dept_id=d.dep_id
group by d.dep_name
having count(e.emp_id)=count(distinct e.salary)


select o.sub_category
from orders o
inner join returns r on o.order_id=r.order_id
group by o.sub_category
having count(distinct r.return_reason)=3


select city
from orders o
left join returns r on o.order_id=r.order_id
group by city
having count(r.order_id)=0

select top 3 sub_category,sum(o.sales) as return_sales
from orders o
inner join returns r on o.order_id=r.order_id
where o.region='East'
group by sub_category
order by return_sales  desc


select * from dept
select * from employee

select sub_category from orders


select o.city from orders o join returns r on o.order_id=r.order_id
where r.order_id is null
group by o.city



select * from orders
select * from returns
