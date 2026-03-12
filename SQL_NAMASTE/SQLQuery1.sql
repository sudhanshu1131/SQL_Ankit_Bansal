select * from orders where customer_name like '_a_d%'

select * from orders where order_date between '2020-12-01' and '2020-12-31'

select * from orders where ship_mode not in('Standard Class','First Class') and ship_date>'2020-11-30'

select * from orders where customer_name not like 'A%n'

select * from orders where profit<0

select * from orders where quantity<3 or profit=0

select * from orders where region='south' and discount>0

select top 5 * from orders where category='Furniture' order by sales desc

select * from orders where category in('Furniture','Technology') order by sales desc

select   * from orders where 
order_date between '2020-01-01' and '2020-12-31' and ship_date between '2021-01-01' and '2021-12-31'

--Day 4 Assignment'
update orders set city=null where order_id in('CA-2020-161389' , 'US-2021-156909')
select * from orders where order_id in('CA-2020-161389' , 'US-2021-156909')

select * from orders where city is null

select sum(profit) as Total_profit ,category ,min(order_date) as first_order,max(order_date) as latest_order from orders group by category

Select sub_category from orders group by sub_category having avg(profit)>max(profit)/2 

select student_id,count(*) as total_records,count(distinct marks)as distinct_marks
from exams where subject in ('Physics','Chemistry') group by student_id
having count(*)=2 and count(distinct marks)=1

select * from orders
select category,sum(quantity) as Total_product from orders group by category

select top 5 sub_category,sum(quantity) as Total_Quantity_Sold from orders where region='west' 
group by sub_category order by  Total_Quantity_Sold desc

select region,ship_mode ,sum(sales) as Total_sales from orders where year(order_date)='2020' group by region,ship_mode 

--Day 5
--Q1
select count(o.order_id) as Total_Return ,region from orders o
join returns r on o.order_id=r.order_id group by region

select region,count(distinct o.order_id) as no_of_return_orders
from orders o
inner join returns r on o.order_id=r.order_id
group by region

--Q2
select sum(sales) as Total_Sales,category from orders o
left join returns r on o.order_id=r.order_id
where r.order_id is null
group by category

select category,sum(o.sales) as total_sales
from orders o
left join returns r on o.order_id=r.order_id
where r.order_id is null
group by category

--Q3
select dep_name, Avg(salary) As Avg_salary 
from employee e join dept d on e.dept_id=d.dep_id
group by dep_name

select d.dep_name,avg(e.salary) as avg_sal
from employee e
inner join dept d on e.dept_id=d.dep_id
group by d.dep_name


--Q4
select dep_name 
from employee e join dept d on e.dept_id=d.dep_id
group by dep_name
having count(order_id)=count(distinct salary)






select * from orders
select * from returns












