--String Function 
select order_id,customer_name
,reverse(customer_name) as rev
,replace(order_id,'CA','PB') as replace_ca
,replace(customer_name,'A','B')as replace_AB
,translate(customer_name,'AQ','TP') as translate_AG
,len(customer_name) as len_name
,left(customer_name,4) as name_4
,right(customer_name,5) as name_5
,substring(customer_name,4,5) as substr45
--finding the first name 
,left(customer_name,charindex(' ',customer_name)) as first_name
,substring(order_id,4,4) as order_year
,charindex(' ',customer_name) as space_position
,charindex('C',customer_name) as space_position
,concat(order_id,'  ',customer_name) as mixed_column
,order_id+' '+customer_name
from orders;

---null handling function 
select order_id,city,isnull(city,'unknown')as new_city 
,state,coalesce(city,state,region,'unknown') as new_city
from orders
--where city is null
order by city


select top 5 order_id,sales
,cast(sales as int) as sales_int 
,round(sales,1) as sales_round from orders

---set 
--union ,unionall
create table orders_east
(
order_id int,
region varchar(10),
sales int
);

insert into orders_west values(1,'west',100),(2,'West',200)
insert into orders_east values(3,'east',100),(4,'east',300)


select * from orders_east;
select * from orders_west;

-- union all give all the data including duplicates
select * from orders_east
union all
select * from orders_west;

--- union gives the data or table excuding the duplicates 




