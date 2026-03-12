--self Join

select e1.emp_name,e2.emp_name as Manager_name
from employee e1 join employee e2 on e1.manager_id=e2.emp_id

select e1.emp_name,e2.emp_name as Manager_name
from employee e1 join employee e2 on e1.manager_id=e2.emp_id
where e1.salary>e2.salary

--STRING FUNCTION 
--Find the list of employee who has same department 
select dept_id,STRING_AGG(emp_name,',') list_of_employees 
from employee
group by dept_id

--Find the list of employee who has same department order by name  
select dept_id,STRING_AGG(emp_name,',') Within Group (order by emp_name) list_of_employees 
from employee
group by dept_id

--Find the list of employee who has same department order by salary  
select dept_id,STRING_AGG(emp_name,',') Within Group (order by salary) list_of_employees 
from employee
group by dept_id
select * from employee

--DATE FUNCTION
select order_id, order_date ,
datepart(year,order_date) as Year_of_order_date,datepart(month,order_date) as Month_of_order_date,
datepart(week,order_date) as Week_of_order_date,
datename(month,order_date) as Date_name,
datename(weekday,order_date) as Week_name
from orders

--we have to add 5 in all the paramneters 
select order_id, order_date ,
dateadd(day,5,order_date) as order_date_5,
dateadd(week,5,order_date) as ordr_date_week_5,
dateadd(day,-5,order_date) as order_date_day_5_minus
from orders

--date DIFF -Date difference b/w two days
select order_id, order_date,ship_date,
datediff(day, order_date,ship_date) as date_diff_days,
datediff(week, order_date,ship_date) as date_diff_weeks
from orders

--CASE WHEN function 

select order_id,profit ,
case
when profit <100 then 'Low Profit'
when profit <250 then 'Medium Profit'
when profit <400 then 'High Profit'
else 'High Profit'
end as profit_category
from orders
