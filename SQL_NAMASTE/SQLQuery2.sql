--- day 5 
--Q1
select region,count(distinct r.order_id) as Total_return 
from orders o
join returns r 
on o.order_id=r.order_id
group by region 

--Q2
select category, sum(o.sales) as Total_sales
from orders o
left join returns r 
on o.order_id=r.order_id
where r.order_id is null
group by category

--Q3
select	dep_name,avg(salary) as Avg_sal 
from employee e
join dept d
on e.dept_id=d.dep_id
group by dep_name
select * from employee
select * from dept

--Q4
-- write a query to print dep names where none of the employee have same salary
select dep_name 
from employee e
join 
dept d
on e.dept_id=d.dep_id
group by dep_name
having count(emp_id) = count(distinct salary)

--Q5
select sub_category
from orders o
join returns r
on o.order_id=r.order_id
group by sub_category
having count(distinct return_reason)=3

--Q6
select o.city 
from orders o
left join 
returns r
on o.order_id=r.order_id
group by city
having count(r.order_id)=0


--Q7
select top 3 sub_category,sum(sales) as Returned_sales
from orders o
join returns r
on o.order_id=r.order_id
where region ='East'
group by sub_category
order by Returned_sales desc


--Q8

select * from dept
select d.dep_name 
from  dept d left join  employee e
on d.dep_id=e.dept_id 
where e.dept_id is null
group by d.dep_name

--Q9
select * from employee
select e.*
from  employee e
left join dept d
on e.dept_id=d.dep_id 
where d.dep_id is null

--Day 6
--Q1
select e1.emp_name as Employee_name,e2.emp_name as Manager_name , datediff(day,e1.dob,e2.dob) as Date_diff_days
--select e1.*,e2.*
from employee e1 
join employee e2
on e1.manager_id=e2.emp_id
where datediff(day,e1.dob,e2.dob)>0

--Q2
select o.sub_category 
from orders o 
left join returns r
on o.order_id=r.order_id
where datename(month,o.order_date)='November'
group by sub_category
having count(r.order_id)=0

--Q3
select order_id from orders 
group by order_id 
having count(1)=1

--Q4
select e2.emp_name as Manager_name ,STRING_AGG(e1.salary,',') within group (order by e1.salary)
from employee e1
join employee e2
on e1.manager_id=e2.emp_id
group by e2.emp_name

--Q5
select order_id,order_date,ship_date,datediff(day,order_date,ship_date)-2*datediff(week,order_date,ship_date) as business_days
from orders

--Q6
select o.category,sum(o.sales) as total_sales,sum(case when r.order_id is not null then sales  end) as Returned_sales
from orders o
left join returns r
on o.order_id =r.order_id
group by category
--Q7
select category , sum(case when datepart(year,order_date)=2019 then sales end) as total_sales_2019,
sum(case when datepart(year,order_date)=2020 then sales end) as total_sales_2020
from orders
group by category

--Q8
select top 5 city ,avg(datediff(day,order_date,ship_date)) as Avg_Diff_date
from orders 
where region ='West'
group by city 
order by Avg_Diff_date desc

--Q9
select e1.emp_name as Employee_name, e2.emp_name as manager_name,e3.emp_name as Senior_Manager 
from employee e1 
join employee e2 on e1.manager_id=e2.emp_id
join employee e3 on e2.manager_id=e3.emp_id
