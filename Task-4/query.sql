--12 Queries -----------------------------------------

--1 Query: Order detais with customer and product info 

select o.orderid,c.customername,p.productname,o.sales 
from orders o
inner join customers c on o.customerid=c.customerid
inner join products p on o.productid=p.productid
limit 10;

--2 Query: Category wise total sales

select p.category,sum(o.sales) as totalsales
from orders o 
inner join products p on o.productid=p.productid
group by p.category
order by totalsales desc;

--3 Query: Top 5 customers by total sales

select c.customerid,c.customername ,sum(o.sales) as totalsales
from orders o
inner join customers c on o.customerid=c.customerid
group by c.customerid,c.customername
order by totalsales desc limit 5;

--4 Query: All customers with order count 

select distinct c.customerid,c.customername,count(o.rowid) as totalorders
from customers c
left join orders o on c.customerid=o.customerid
group by c.customerid,c.customername
order by totalorders desc limit 10;

--5 Query:All products with total sales(including unsold products) 

select distinct p.productid,p.productname,coalesce(sum(o.sales),0)as totalsales
from products p 
left join  orders o  on p.productid =o.productid
group by p.productid, p.productname
order by totalsales asc limit 10;

--6 Query: High value cities (total sales > 50000)

select c.city,c.state,sum(o.sales) as citysales
from orders o
join customers c on o.customerid=c.customerid
group by c.city,c.state
having sum(o.sales)>50000
order by citysales desc;

--7 Query: Repeat shipping  mode segments with at least  500 orders

select c.segment ,o.shipmode ,count(sales) as ordercount ,sum(o.sales)as totalsales 
from orders o 
join customers c on  o.customerid=c.customerid
group by c.segment,o.shipmode
having count(sales)>500
order by totalsales desc;

--8 Query: Order with sales above overall average order sales 

select orderid,customerid,productid,sales
from orders
where sales > (select  avg(sales) from orders )
order by  sales desc limit 10;

--9 Query: Customers whose total sales are above average  customer sales 

select customerid,sum(sales) as customersales
from orders
group by  customerid 
having sum(sales)>(select sum(sales) /count (distinct customerid) from orders )
order by customersales
desc limit 10;

---10 Query: Products that appear in orders above 1000 sales 

select productid,productname from products
where productid in(select distinct productid 
from orders where sales >1000) limit 10;

--11 Query: Monthly revenue (yyyy-mm)

select to_char(orderdate,'yyyy-mm')as ordermonth,
count(distinct orderid)as totalorders,sum (sales) as monthlrevenue 
from orders
group by 1 order by 1 limit 10;

--12 Query : Sales bucket /low value flag using case 

select orderid,sales,
case 
when sales < 10 then 'low'
when sales <=500 then 'medium'
else 'high' end as orderbucket
from orders limit 10;