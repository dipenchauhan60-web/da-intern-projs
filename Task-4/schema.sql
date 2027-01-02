--3 Tables

--1 customres table
create table customers(
	customerid varchar(50) primary key,
	customername varchar(50),
	segment varchar(50),
	country varchar(50),
	city varchar(50),
	state varchar(50),
	postalcode varchar(50),
	region varchar(50)
);
select * from customers;

--2 products table
create table products(
	productid varchar(50) primary key,
	productname text,
	category varchar(50),
	subcategory varchar(50)
);
select * from products;

--3 orders table
create table  orders(
	rowid int primary key,
	orderid varchar(50),
	orderdate date,
	shipdate date,
	shipmode varchar(50),
	customerid varchar(50) references customers(customerid),
	productid varchar(50) references products(productid),
	sales numeric(10,2)
);
select * from orders;