--- Find Average Order value
select avg(Total_sales) from
(select order_id,sum(sales) as Total_sales
from orders
group by order_id) aggregated_sales


-- Find All the Orders whose sales is greater than avg(sales)
select order_id
from orders
group by order_id
having sum(sales) >(select avg(Total_sales) from
(select order_id,sum(sales) as Total_sales
from orders
group by order_id) aggregated_sales)


-- employee that have no dept 
select * from employee
where dept_id not in (select dep_id from dept)

select *,(select avg(salary) from employee) as avg_sal from employee 
where dept_id not in (select dep_id from dept);


-- Find All the Orders whose sales is greater than avg(sales) using joins 
select A.*,B.*
from
(select order_id,sum(sales) as Order_sales
from orders
group by order_id) A
join 
(select avg(aggregated_sales.Total_sales) as Avg_Order_value from
(select order_id,sum(sales) as Total_sales
from orders
group by order_id) aggregated_sales) B
on 1=1
where  Order_sales>Avg_Order_value


select * from employee

-- Find Avg of employees department wise 
select e.*,t.Avg_sal  from 
employee e
join 
(select dept_id,avg(salary) as Avg_sal 
from employee 
group by dept_id ) t
on e.dept_id=t.dept_id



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

select * from icc_world_cup

select Team_name,count(1) as Total_match_played ,sum(Win_count) as Total_win ,count(1)-sum(Win_count) as Total_loss from
(select Team_1 as Team_name,case when Team_1=Winner then 1 else 0 end as Win_count
from icc_world_cup
union all
select Team_2 as Team_name,case when Team_2=Winner then 1 else 0 end as Win_count
from icc_world_cup) t
group by Team_name

----CTE Common Table Expression 

with team as 
(select Team_1 as Team_name,case when Team_1=Winner then 1 else 0 end as Win_count
from icc_world_cup
union all
select Team_2 as Team_name,case when Team_2=Winner then 1 else 0 end as Win_count
from icc_world_cup)

select Team_name,count(1) as Total_match_played ,sum(Win_count) as Total_win ,count(1)-sum(Win_count) as Total_loss 
from team
group by Team_name


with manager as
(select dept_id,avg(salary) as Avg_sal 
from employee 
group by dept_id )

select e.*,m.Avg_sal  from 
employee e
join 
manager m
on e.dept_id=m.dept_id












with order_wise_sales as (select order_id,sum(sales) as Order_sales
from orders
group by order_id)


select A.*,B.*
from
order_wise_sales A
join 
(select avg(aggregated_sales.Order_sales) as Avg_Order_value from
order_wise_sales as aggregated_sales) B
on 1=1
where  Order_sales>Avg_Order_value