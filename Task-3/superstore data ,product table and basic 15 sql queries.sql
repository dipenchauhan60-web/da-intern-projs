create database superstore;

create table product(
	rowid int primary key,
	orderid varchar(50),
	orderdate date,
	shipdate date,
	shipmode varchar(50),
	customerid varchar(50),
	customername varchar(50),
	segment varchar(50),
	country varchar(50),
	city varchar(50),
	state varchar(50),
	postalcode varchar(20),
	region varchar(50),
	productid varchar(50),
	category varchar(100),
	subcategory varchar(100),
	productname text,
	sales int
	);
select * from product;

-- Query 1: Top 10 order by sales.

select orderid,orderdate,customername,region,category,productname,sales 
from product order by sales  desc limit 10;

-- Query 2: All orders  from one region  in 2017.

select  orderid,orderdate,region,sales
from product where region = 'West' and orderdate
between '2017-01-01' and '2017-12-31' order by orderdate;

-- Query 3: Unique regions in the dataset (distinct).

select distinct region 
from product;

-- Query 4: Order palced in East and South (Used IN).

select orderid,region
from product
where region in ('East','South');

-- Query 5: Orders excluding Standard class shipping.

select distinct orderid,shipmode
from product
where shipmode not in ('Standard Class');

-- Query 6: Customers starting with 's' and ending with 'n'.

select disticustomername
from product
where customername  like 'S%n';

-- Query 7: Product containing 'Printer'.

select distinct productname 
from product
where productname like '%Printer%';

-- Query 8: Sales between 2000 and 2500 top 15.

select orderid, sales
from product where sales 
between 2000 and 2500 order by sales desc limit 15 ;

-- Query 9: Orders shipped in Quarter1 2016.

select distinct orderid,customername,shipdate,category,subcategory
from product where shipdate 
between '2016-01-01' and '2016-03-01';

-- Query 10: Consumer or Corporate Segments.

select distinct customername,segment from product 
where segment in ('Consumer','Corporate')
order by customername;

-- Query 11: Orderid starting with 'Us-'.

select distinct orderid 
from product 
where orderid like 'US-%';

-- Query 12: High-values Technology orders in 2018.

select orderid,orderdate,category,sales from product
where category='Technology' and orderdate 
between '2018-01-01' and '2018-12-31' and sales>=1500;

-- Query 13: Highest 5 sales in orders.

select orderid,sales
from product
order by sales desc limit 5;

-- Query 14: Unique Category and Shipmode Pairs.

select distinct category,shipmode
from product;

-- Query 15:  California or Texas orders in Home-Office

select distinct customername,state,segment,sales
from product where state in ('California','Texas')
and segment='Home Office';