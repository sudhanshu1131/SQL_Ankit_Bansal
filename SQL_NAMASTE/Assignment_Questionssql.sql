--write a query to get region wise count of return orders
select region,count(distinct r.order_id) as total_count
from orders o 
inner join returns r 
on o.order_id=r.order_id 
group by region

-- write a query to get category wise sales of orders that were not returned
select category,sum(o.sales) as Total_sales 
from orders o 
left join returns r 
on o.order_id=r.order_id 
where r.order_id is null
group by category

select category,sum(o.sales) as total_sales
from orders o
left join returns r on o.order_id=r.order_id
where r.order_id is null
group by category



select * from returns
select * from orders

--write a query to print dep name and average salary of employees in that dep .
select d.dep_name,avg(salary) as Avg_sal
from employee e
join dept d 
on e.dept_id=d.dep_id 
group by d.dep_name


select * from employee
select * from [dbo].[dept]
--write a query to print dep names where none of the emplyees have same salary.


select d.dep_name
from employee e
inner join dept d on e.dept_id=d.dep_id
group by d.dep_name
having count(e.emp_id)=count(distinct e.salary)

-- write a query to print sub categories where we have all 3 kinds of returns (others,bad quality,wrong items)

select o.sub_category 
from orders o 
join returns r
on o.order_id=r.order_id
group by sub_category
Having COUNT(distinct r.return_reason)=3



--6- write a query to find cities where not even a single order was returned.

select o.city
from orders o 
left join returns r 
on o.order_id=r.order_id 
--where r.order_id is null
group by o.city 
having count(r.order_id)=0

--write a query to find top 3 subcategories by sales of returned orders in east region

select top 3 o.sub_category,sum(o.sales) as Total_sales 
from orders o
join returns r
on o.order_id=r.order_id
where region='East'
group by sub_category 
order by Total_sales desc

--write a query to print dep name for which there is no employee

select d.dep_name 
from  dept d left join  employee e
on e.dept_id=d.dep_id 
where e.dept_id is null
group by d.dep_name 

---write a query to print employees name for dep id is not avaiable in dept table 

select e.emp_name 
from employee e 
left join dept d on d.dep_id=e.dept_id
where d.dep_id is null

select * from employee
select * from dept



----DAY 6 
--1- write a query to print emp name , their manager name and diffrence in their age (in days) 
--for employees whose year of birth is before their managers year of birth

select e1.emp_name,e2.emp_name , datediff(day,e1.dob,e2.dob) as Date_diff_days
--select e1.*,e2.*
from employee e1 
join employee e2
on e1.manager_id=e2.emp_id
where datediff(day,e1.dob,e2.dob)>0


--2- write a query to find subcategories who never had any return orders in the month of november (irrespective of years)

select o.sub_category 
from orders o 
left join returns r
on o.order_id=r.order_id
where r.order_id is null and datename(month,o.order_date)='November'
group by sub_category

select sub_category
from orders o
left join returns r on o.order_id=r.order_id
where DATEPART(month,order_date)=11
group by sub_category
having count(r.order_id)=0;
--3- orders table can have multiple rows for a particular order_id when customers buys more than 1 product in an order.
--write a query to find order ids where there is only 1 product bought by the customer.


select order_id --,count(order_id) , count(product_id)
from orders
group by order_id 
having count(distinct order_id) = count(distinct product_id)

select order_id
from orders 
group by order_id
having count(1)=1


--4- write a query to print manager names along with the comma separated list(order by emp salary) of all employees directly reporting to him.

select e2.emp_name as Manager_name , STRING_AGG(e1.salary,', ') WITHIN GROUP(order by e1.salary) as Employee_salary
from employee e1 
join employee e2 
on e1.manager_id=e2.emp_id
group by e2.emp_name

select * from employee


--5- write a query to get number of business days between order_date and ship_date (exclude weekends). 
--Assume that all order date and ship date are on weekdays only
select order_id,order_date,ship_date ,datediff(day,order_date,ship_date)-2*datediff(week,order_date,ship_date) as Business_days
from orders


select * from orders
select * from returns
select * from employee
--6- write a query to print 3 columns : category, total_sales and (total sales of returned orders)


select o.category, sum(o.sales) as Total_sales, sum(case when r.order_id is not null then sales end) as Total_Return_sales
from orders o
left join returns r
on o.order_id =r.order_id
group by o.category

select category, sum(o.sales) as Total sales ,sum(case when r.order
from orders



--7- write a query to print below 3 columns
--category, total_sales_2019(sales in year 2019), total_sales_2020(sales in year 2020)

select category, sum(case when datepart(year,order_date)=2019 then sales end) as Total_sales_2019, sum(case when datepart(year,order_date)=2020 then sales end) as Total_sales_2020
from orders 
group by category

--8- write a query print top 5 cities in west region by average no of days between order date and ship date.

select top 5 city,AVG(number_of_days) as avg_days
from (
select region,city,ship_date,DATEDIFF(day,order_date,ship_date) as number_of_days
from orders
where region='West'
)a
group by city
order by avg_days desc 


select top 5 city, avg(datediff(day,order_date,ship_date) ) as avg_days
from orders
where region='West'
group by city
order by avg_days desc


--9- write a query to print emp name, manager name and senior manager name (senior manager is manager's manager)
select e1.emp_name as Employee_name, e2.emp_name as manager_name,e3.emp_name as Senior_Manager 
from employee e1 
join employee e2 on e1.manager_id=e2.emp_id
join employee e3 on e2.manager_id=e3.emp_id


select e1.*, e2.*,e3.*--,e3.emp_name as Senior_Manager 
from employee e1 
join employee e2 on e1.manager_id=e2.emp_id
join employee e3 on e2.manager_id=e3.emp_id


select * from employee

---DAY 7------
--1- write a query to produce below output from icc_world_cup table.
--team_name, no_of_matches_played , no_of_wins , no_of_losses


create table icc_world_cup
(
Team_1 Varchar(20),
Team_2 Varchar(20),
Winner Varchar(20)
);
INSERT INTO icc_world_cup values('India','SL','India');
INSERT INTO icc_world_cup values('SL','Aus','Aus');
INSERT INTO icc_world_cup values('SA','Eng','Eng');
INSERT INTO icc_world_cup values('Eng','NZ','NZ');
INSERT INTO icc_world_cup values('Aus','India','India');


--Q1 1- write a query to produce below output from icc_world_cup table.
--team_name, no_of_matches_played , no_of_wins , no_of_losses


select * from icc_world_cup

--2- write a query to print first name and last name of a customer using orders table(everything after first space can be considered as last name)
--customer_name, first_name,last_name
select customer_name, left(customer_name,charindex(' ',customer_name)) as first_name,right(customer_name,len(customer_name) - charindex(' ',customer_name)) as Last_name
from orders

select customer_name, right(customer_name,len(customer_name) - charindex(' ',customer_name)) as Last_name
from orders


--3- write a query to print below output using drivers table. 
--Profit rides are the no of rides where end location of a ride is same as start location of immediate next ride for a driver
--id, total_rides , profit_rides
--dri_1,5,1
--dri_2,2,0







--4- write a query to print customer name and no of occurence of character 'n' in the customer name.
--customer_name , count_of_occurence_of_n


select customer_name, len(customer_name) - len(replace(customer_name,'n',''))  as no_of_occ
from orders

--5-write a query to print below output from orders data. example output
--hierarchy type,hierarchy name ,total_sales_in_west_region,total_sales_in_east_region
---category , Technology, ,
--category, Furniture, ,
--category, Office Supplies, ,
--sub_category, Art , ,
--sub_category, Furnishings, ,
--and so on all the category ,subcategory and ship_mode hierarchies

select category as hierarchy_type, category,
SUM(case when region='west' then sales end) as total_sales_in_west_region ,SUM(case when region='east' then sales end) as total_sales_in_east_region 
from orders
group by category
union all
select sub_category as hierarchy_type, sub_category,
SUM(case when region='west' then sales end) as total_sales_in_west_region ,SUM(case when region='east' then sales end) as total_sales_in_east_region 
from orders
group by sub_category
union all
select 
'ship_mode ',ship_mode 
,sum(case when region='West' then sales end) as total_sales_in_west_region
,sum(case when region='East' then sales end) as total_sales_in_east_region
from orders
group by ship_mode 


--6- the first 2 characters of order_id represents the country of order placed . write a query to print total no of orders placed in each country
--(an order can have 2 rows in the data when more than 1 item was purchased in the order but it should be considered as 1 order)

select LEFT(order_id,2) as country,COUNT(distinct order_id) as cnt 
from orders 
group by LEFT(order_id,2)


select dept_id,max(salary) as maximum_sal
from employee 
group by dept_id

select * from employee



-- Extra Questions 
select Team,count(1) as Played,sum(wins) as Total_wins,sum(draw) as Total_Draw ,
count(1) -sum(wins) - sum(draw) as Loss ,sum(wins)*2 +sum(draw) as Points from(
select team1 as Team ,case when team1=winner then 1 else 0 end as wins,
case when result='DRAW' then 1 else 0 end as draw from matches
union all
select team2 as Team,case when team2=winner then 1 else 0 end as wins,
case when result='DRAW' then 1 else 0 end as draw  from matches
) new
group by Team


--DAY 9
--1- write a query to find premium customers from orders data. 
--Premium customers are those who have done more orders than average no of orders per customer.


with customers  as (
select customer_id ,count(distinct order_id) as total_count_order
from  orders 
group by customer_id
)
select * from customers
where total_count_order>(select avg(total_count_order) from customers)





select * from orders
--Q 2- write a query to find employees whose salary is more than average salary of employees in their department
select * from employee

select *
from employee e1 
join
(
select dept_id,avg(salary) as Avg_sal
from employee
group by dept_id
) sal
on e1.dept_id=sal.dept_id
where e1.salary>Avg_sal

--3- write a query to find employees whose age is more than average age of all the employees.

select * from employee e1
join 
(select avg(emp_age) as avg_age
from employee) e2 
on 1=1
where emp_age> avg_age

--4- write a query to print emp name, salary and dep id of highest salaried employee in each department 


select e1.*
from employee e1
join
(select  dept_id,max(salary) as MAximum_sal
from employee
group by dept_id) d
on e1.dept_id=d.dept_id
where e1.salary = d.MAximum_sal
order by MAximum_sal desc

--5- write a query to print emp name, salary and dep id of highest salaried overall
select *
from employee e1
join
(select max(salary) as Max_sal from employee) d
on 1=1
where salary = Max_sal




-- Extra Question 
select event_status,MIN(event_date) as mindate,max(event_date) as maxdate
from
(
select event_status , 
event_date - row_number() over (partition by event_status order by event_date ) as rn
from events1
) as grp
--where rn=1
group by event_status,rn
order by mindate 
select * from events1



-- 6- write a query to print product id and total sales of highest selling products (by no of units sold) in each category
select * from orders

select product_id ,max(Total_product_count),sum(sales) as Total_sales
from (

select product_id,category,sum(quantity) as Total_product_count ,sum(sales) as Total_sales
from orders
group by product_id,category) t
group by product_id


--DAY 10---------------------------------------------------------------------------------

--1- write a query to print 3rd highest salaried employee details for each department (give preferece to younger employee in case of a tie). 
--In case a department has less than 3 employees then print the details of highest salaried employee in that department.

with rnk as
(select * ,
dense_rank() over(partition by dept_id order by salary desc) as rn 
from employee)
,cte as
(select dept_id,COUNT(emp_id) as cnt from employee group by dept_id)
select r.* from rnk r
inner join cte c
on r.dept_id=c.dept_id
where rn=3 or (cnt<3 and rn=1)


--2- write a query to find top 3 and bottom 3 products by sales in each region.

select * from orders

with cte as (
select region,product_id  ,sum(sales) as Total_sales
from orders
group by region,product_id )
 , rn1 as 
 (select *,
row_number() over (partition by region order by Total_sales desc) as rn from  cte)
--,row_number() over ( order by Total_sales asc) as rn1 
select * from rn1
where rn<=3

with cte1 as
(
select region,product_id,sum(sales) as Total_sales from orders group by region,product_id
)
,cte2 as
(
select *,
row_number() over (partition by region order by Total_sales desc) as rn
,row_number() over (partition by region order by Total_sales ) as bot
from cte1
)
select *, case when rn<=3 then 'Top 3' else 'Botoom 3' end as marker from cte2
where rn <=3 or bot<=3
--order by Total_sales desc

select *,
rank() over (partition by dept_id order by salary desc) as rnk
,row_number() over (partition by dept_id order by salary desc) as rn
,dense_rank() over (partition by dept_id order by salary desc) as drn
from employee



--3- Among all the sub categories..which sub category had highest month over month growth by sales in Jan 2020.
select * from orders

;with cte as (
select *,datepart(month,order_date) as order_month
,datepart(year,order_date) as order_year
from orders)
, cte1 as(
select 
sub_category ,sum(sales) as Total_sales,order_month,order_year from cte
group by sub_category,order_month,order_year
)
--select * from cte1

,cte2 as(
select *,
lag(Total_sales,1) over (order by order_month) from cte1 
where order_year=2020

)
select * from cte2







;with cte1 as (
select *,datepart(YEAR,dob) as dob_year from employee
)
,cte2 as (
select dob_year,sum(salary) as Total_sal from cte1 group by dob_year
)
,cte3 as (
select *,lag(Total_sal,1) over (order by dob_year) as lag_sal
 from cte2 )

select *,lag_sal-Total_sal as growth from cte3

with cte1 as
(
select datepart(month,order_date) as month1,sub_category, sum(sales) as total_sal 
from orders
where datepart(year,order_date)='2020' and datepart(month,order_date)=1
group by datepart(month,order_date),sub_category
)
select *,
LAG(total_sal,1) over(order by total_sal) as growth
from cte1


--4- write a query to print top 3 products in each category by year over year sales growth in year 2020.

select * from orders


;with cte1 as (
select  category,product_id,datepart(year,order_date) as order_Year,sum(sales) as total_sales
from orders 
group by category,product_id,datepart(year,order_date)
--000 by order_Year 
)
, cte2 as(
select *,lag(total_sales,1) over (partition by category,product_id order by order_Year) as pre_sale
from cte1
)
,cte3 as
(
select *, (total_sales-pre_sale)/(pre_sale) as YoY_growth
,ROW_NUMBER() over(partition by category order by (total_sales-pre_sale)/(pre_sale) desc) as rn
from cte2
where order_Year=2020
)
select * from cte3 where rn<=3


with cat_sales as (
select category,product_id,datepart(year,order_date) as order_year, sum(sales) as sales
from orders
group by category,product_id,datepart(year,order_date)
)
, prev_year_sales as (select *,lag(sales) over(partition by category,product_id order by order_year) as prev_year_sales
from cat_sales)
,rnk as (
select   * ,rank() over(partition by category order by (sales-prev_year_sales)/prev_year_sales desc) as rn
from prev_year_sales
where order_year='2020'
)
select * from rnk where rn<=3


--5 write a query to get start time and end time of each call from above 2 tables.
--Also create a column of call duration in minutes.Please do take into account that
--there will be multiple calls from one phone number and each entry in start table has a corresponding entry in end table.

select * from  call_start_logs
 select * from call_end_logs

 select * from  call_start_logs c
 join call_end_logs e
 on c.phone_number = e.phone_number 

 -----Extra Question ------------------
--Temperature > prevoius day

select * from Weather

;with cte1 as
(
select *,
lead(temperature,1) over (order by recordDate) as lead_temp
,datediff(day,lag(recordDate,1) over (order by id),recordDate) as datedf
from Weather
)

select id 
from cte1
where temperature>lead_temp and datedf=1
--where temperature<lead_temp

-------------Exta Question ---------------------------------
-- Extra Question 
select * from events1
;WITH cte AS (
    SELECT
        event_date,
        event_status,
        DATEADD(
            DAY,
            - ROW_NUMBER() OVER (
                PARTITION BY event_status
                ORDER BY event_date
            ),
            event_date
        ) AS grp
    FROM events1
)
SELECT
    event_status,
    MIN(event_date) AS start_date1,
    MAX(event_date) AS end_date
FROM cte
GROUP BY event_status, grp
ORDER BY start_date1;

select * from events1
select *, ROW_NUMBER() OVER (PARTITION BY event_status ORDER BY event_date) as grp
FROM events1

select *,DATEADD(DAY,- ROW_NUMBER() OVER (PARTITION BY event_status ORDER BY event_date),event_date) as grp
FROM events1




---Extra Question ---------------------------
---------Find running amount
select * from input_transactions

select *,
sum(case when type1 = 'deposit' THEN amount 
    when type1 = 'withdrawal' then -amount end) over (order by transaction_date, transaction_id  ) as running_amount 
       
from input_transactions

----------------------------------Extra Question ----------------
select * from transactions

select user_id ,datedif,min(transaction_date) as min_date
from(
select *,DATEADD(day,-rn,transaction_date) as datedif
	from(
	 select *, 
	 row_number() over (order by transaction_id) as rn
	 from transactions)
	d)
a
group by user_id ,datedif
having count(datedif)>=3


---------------Extra Question--------------------
select * from  Logs

;with cte as 
(
select *, 
log_id -row_number() over(order by log_id) as diff
from Logs
)
, cte2 as
(
select 
)
select diff,min(log_id) as start_time,max(log_id) as end_time
from cte2
group by diff


------------Extra Question -------------------------------------
SELECT * FROM testt;

with grp_asc as
(
SELECT key_id
, STRING_AGG(value1,':') within group (order by seq) as grp1
FROM testt 
group by key_id
),
grp_desc as
(
SELECT key_id
, STRING_AGG(value1,':') within group (order by seq desc) as grp2
FROM testt 
group by key_id
)
select gps.key_id from grp_asc gps
join grp_desc gpd
on gpd.key_id=gps.key_id
where grp1=grp2;

---------------------Extra Question ---------------------------------------
select * from customer_transactions 

select customer_id, datepart(year,transaction_date) as order_year , datepart(month,transaction_date) as order_month,
sum(revenue) as total_revenue
from customer_transactions
group by  customer_id, datepart(year,transaction_date),datepart(month,transaction_date) 
having count(distinct product_category) >=3
order by order_month,total_revenue desc



--1- write a sql to find top 3 products in each category by highest rolling 3 months total sales for Jan 2020.


with cte1 as (
select category,product_id,datepart(year,order_date) as order_year,datepart(month,order_date) as order_month, sum(sales) as sales
from orders 
group by category,product_id,datepart(year,order_date),datepart(month,order_date)
)
,cte2 as (
select *,
sum(sales) over(partition by category,product_id order by order_year,order_month rows between 2 preceding and current row ) as roll_3_month_sale
from cte1)
,cte3 as 
(
select *,rank() over(partition by category order by roll_3_month_sale desc) as rn from cte2 
where order_year=2020 and order_month=1
)
select * from cte3
where rn<=3

--2- write a query to find products for which month over month sales has never declined.

;with cte1 as 
(
select product_id ,datepart(year,order_date) as order_year,datepart(month,order_date) as order_month,sum(sales) as Total_sales
from orders
group by product_id,datepart(year,order_date),datepart(month,order_date)
)

select *,
lag(Total_sales,1) over (order by order_year,order_month) as lag_sale
from cte1


--3- write a query to find month wise sales for each category for months
--where sales is more than the combined sales of previous 2 months for that category.

;with cte1 as
(
select category,datepart(year,order_date) as order_year,datepart(month,order_date) as order_month,sum(sales) as Total_sales
from orders
group by category,datepart(year,order_date),datepart(month,order_date)
)
,cte2 as
(
select *,
sum(Total_sales) over (partition by category order by order_year,order_month rows between 2 preceding  and 1 preceding) as combined_sales
from cte1 
)

select * from cte2 
where Total_sales>combined_sales












