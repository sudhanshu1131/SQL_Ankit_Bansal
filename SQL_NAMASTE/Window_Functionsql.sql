
select * from employee

select * from(
select * , row_number() over (partition by dept_id order by salary desc)as rn
from employee)A
where rn<=2


with cte as (
select * , row_number() over(partition by dept_id order by salary) as rn
from employee 
)
select * 
from cte 
where rn<=2



select * ,
row_number() over (partition by dept_id order by salary desc)as rn,
rank() over (partition by dept_id order by salary desc)as rnk
from employee


select * ,
row_number() over (partition by dept_id order by salary desc)as rn,
rank() over (partition by dept_id order by salary desc)as rnk
,row_number() over (partition by dept_id,salary order by salary desc)as combine
from employee


select * ,
row_number() over (partition by dept_id order by salary desc)as rn,
rank() over (partition by dept_id order by salary desc)as rnk
,dense_rank() over (partition by dept_id order by salary desc)as d_rnk
from employee

select * ,
row_number() over ( order by salary desc)as rn,
rank() over ( order by salary desc)as rnk
,dense_rank() over (order by salary desc)as d_rnk
from employee

with cat_product_sales as (
select category,product_id,sum(sales) as category_Sales 
from orders
group by category,product_id)
,rn_sales as (
select *,
rank() over( partition by category order by category_Sales desc) as rn
from cat_product_sales)

select * from rn_sales 
where rn<=5


with rn_sales as (
select category,product_id,
rank() over( partition by category order by sum(sales) desc) as rn
from orders
group by category,product_id)

select * from rn_sales 
where rn<=5

select *,
lead(emp_id,1) over (partition by dept_id order by salary) as lead_sal
,lag(emp_id,1) over (partition by dept_id order by salary) as lag_sal
from employee

select * from employee_1


select *,
DENSE_RANK() over (order by manager_id) as rnk
from employee_1







select * from employees;

with cte as(
select *
,row_number() over (partition by department order by salary) as rn 
, count(*) over(partition by department) as total_count
from employees
)
select * from cte;
select department,AVG(salary) as m_sal
from cte
where rn between total_count/2.0 and (total_count/2.0+1)
group by department;









