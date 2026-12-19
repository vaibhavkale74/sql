CREATE DATABASE RetailDB;

USE RetailDB;



-- 1. Customers
CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50) NOT NULL,
    City VARCHAR(50)
)

-- 2. Categories
CREATE TABLE Categories
(
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL
);

-- 3. Products
CREATE TABLE Products
(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2),
    CategoryID INT NULL,

    CONSTRAINT FK_Products_Categories
        FOREIGN KEY (CategoryID)
        REFERENCES Categories(CategoryID)
);

-- 4. Orders
CREATE TABLE Orders
(
    OrderID INT PRIMARY KEY,
    CustomerID INT NULL,
    OrderDate DATE,

    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);
-- 5. OrderDetails
CREATE TABLE OrderDetails
(
    OrderDetailID INT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,

    CONSTRAINT FK_OrderDetails_Orders
        FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID),

    CONSTRAINT FK_OrderDetails_Products
        FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID)
);



--A. Insert customers
INSERT INTO Customers
    (CustomerID, CustomerName, City)
VALUES
    (1, 'Amit', 'Pune'),
    (2, 'Priya', 'Mumbai'),
    (3, 'Rahul', 'Nashik'),
    (4, 'Sneha', 'Pune'),
    (5, 'Neha', 'Delhi'),
    (6, 'Karan', 'Mumbai'),
    (7, 'Pooja', 'Nagpur');

--B. Insert categories
INSERT INTO Categories
    (CategoryID, CategoryName)
VALUES
    (1, 'Electronics'),
    (2, 'Clothing'),
    (3, 'Furniture'),
    (4, 'Stationery'),
    (5, 'Sports');
--C. Insert products
INSERT INTO Products
    (ProductID, ProductName, Price, CategoryID)
VALUES
    (101, 'Laptop', 55000, 1),
    (102, 'Mobile', 20000, 1),
    (103, 'T-Shirt', 800, 2),
    (104, 'Jeans', 1500, 2),
    (105, 'Office Chair', 5000, 3),
    (106, 'Notebook', 100, 4),
    (107, 'Football', 900, NULL),
    (108, 'Headphones', 2500, NULL);

--D. Insert orders
INSERT INTO Orders
    (OrderID, CustomerID, OrderDate)
VALUES
    (1001, 1, '2026-10-01'),
    (1002, 2, '2026-10-02'),
    (1003, 1, '2026-10-03'),
    (1004, 3, '2026-10-04'),
    (1005, 4, '2026-10-05'),
    (1006, NULL, '2026-10-06'),
    (1007, 6, '2026-10-07');


--E. Insert order details
INSERT INTO OrderDetails
    (OrderDetailID, OrderID, ProductID, Quantity)
VALUES
    (1, 1001, 101, 1),
    (2, 1001, 102, 2),
    (3, 1002, 103, 3),
    (4, 1003, 105, 1),
    (5, 1004, 106, 5),
    (6, 1005, 102, 1),
    (7, 1007, 103, 2);

select * from OrderDetails
select * from Orders
select * from Products
select * from Customers
select * from Categories

--create table product
--(
--productid int primary key,
--productname varchar(30),
--price decimal(5,2)
--constraint fk_product_categories,
--foregin key category_id
--refference categories('ctid')
--)

select * from customers c inner join orders o on c.CustomerID=o.CustomerID;
select * from Categories ca inner join Products p on ca.CategoryID=p.CategoryID;
select * from Products p inner join OrderDetails od on p.ProductID=od.ProductID;
--display customer name and order ids who for customers who live in pune
select c.CustomerName,o.OrderID,c.city
from  Customers c 
full join Orders o
on c.CustomerID=o.CustomerID
where c.city='pune';
--display product name category name and price for products > 1000
select p.ProductName,ca.CategoryName,p.Price
from Products p left join Categories ca on ca.CategoryID=p.CategoryID
where p.price>1000;
--display customer name orders date for orders after 3 oct 2026
select c.customername ,o.OrderDate
from Customers c left join Orders o
on c.CustomerID=o.CustomerID
where OrderDate>'2026-10-3';

--display product name amd quantity for products oreder in quantity >1
select p.ProductName,od.Quantity
from Products p inner join OrderDetails od 
on p.ProductID=od.ProductID
where od.Quantity>1;
--display product name category name sorted by prize highest to lowest
select p.ProductName,ca.CategoryName,p.price
from Products p inner join Categories ca 
on p.CategoryID=ca.CategoryID
order by  p.price desc
--display customer name and order ids sorted by order id from lowest to highest
select o.OrderID,ca.CustomerName
from Orders o inner join customers ca 
on ca.CustomerID=o.CustomerID
order by o.OrderID asc
--diplay each customer and there total number of order
select c.customerid,c.customername,count(o.orderid) as total_order
from customers c left join orders o
on c.customerid=o.customerid
group by c.customerid,c.CustomerName;
--dispaly each category and the no of product in each category
select ca.CategoryName,count(p.ProductID)
from Categories ca left join Products p
on ca.CategoryID=p.CategoryID
group by ca.categoryid ,ca.categoryname;
--display each city and the no of customers from that city who placed orders
select c.city,count(city)
from customers c left join orders o
on c.CustomerID=o.CustomerID
group by c.city;
--display each city and the no of customers from that city who placed order more than 1 order
select c.city,count(c.CustomerID) as toatalcustomer
from customers c left join orders o
on c.CustomerID=o.CustomerID
group by c.city having count(c.customerid)>1;
--display each category and its average prize show only category an average price above 1000
select c.CategoryName,avg(p.price) as avgprice
from Categories c left join Products p 
on c.CategoryID=p.CategoryID
group by c.CategoryName, c.categoryid having avg(p.price)>1000;

-- 
select * from Products
declare @p int
select @p=price from products where productid=104
if @p>2000
begin
print 'primium customer'
end
else
begin
    print'reguler customer'
end
--case
select *,
case when price>2000 then 'premium customer'
else 'reguler customer'
end as customer_type
from Products

alter table products add customer_type varchar(20)
select * from products

update products set customer_type=
case
    when price> 5000 then 'primium customer'
    when price> 2000 then 'regular customer'
    else 'customer'
end
select * from products

--while loop
--syntax-
--while condition
--bigin
----code
--end

--print 1 to 10 numbers
declare @i int
set @i=1
while @i<=10
begin
    print @i
    set @i=@i+1
end
--adding 1000 rs to salry

declare @id int,@maxid int
set @id=1
select @maxid=max(productid) from products
while @id=@maxid
begin
    update products set price=price+1000 where productid=@id
    set @id=@id+1
end
select * from Products

declare @age int
set @age=20
if @age>=18
begin
	print'eligible for voting'
end
else
begin
	print'not eligible for voting'
end

--add a column showing the time 
alter table orders add since_time varchar(20)
select * from Orders
update Orders set since_time=
case
	when 3<= (SELECT DATEDIFF(DAY, orderdate, '2026-10-07')) then 'to many days'
	else 'early orders'
end
select  top 1 *from Orders order by orderdate desc;

select * from Customers
alter table orders add since_time varchar(20)
select * from Orders
update Orders set since_time=
case
	when 3<= (SELECT DATEDIFF(DAY, orderdate, '2026-10-07')) then 'to many days'
	else 'early orders'
end

--function in sql --
--definition-a function is a database object that perform a specific task and returns a value.
--types of function 
--1)scalar fun-it returns single value 2)table value function-returns table
--creating fun for adding two numbers
create function addnumber
(
    @a int,
    @b int
)
returns int
as
begin
    return @a+@b
end
select dbo.addnumber (10,20) as total
--fun for square
create function squareofnum
(
    @a int
)
returns int
as
begin
    return @a*@a
end
select dbo.squareofnum (10) as total
--display info
create function myinfo
(
    @name varchar(30),
    @sirname varchar(30),
    @age int,
    @city varchar(20)
)
returns varchar
as
begin
    return @name @sirname @age  @city
end
select dbo.myinfo ('vaibhavi','kale',20,'pune') as total


CREATE FUNCTION get_employee_info(emp_id INT)
RETURNS VARCHAR(255)
DETERMINISTIC
BEGIN
    DECLARE emp_name VARCHAR(100);
    DECLARE emp_city VARCHAR(100);
    DECLARE result VARCHAR(255);

    SELECT CustomerName, city
    INTO emp_name, emp_city
    FROM customers
    WHERE id = emp_id;
    SET result = CONCAT('Name: ', emp_name, ', city: ', emp_city);
 RETURN result;
END$$
SELECT get_employee_info(1) AS EmployeeInfo;
select * from Customers
--example off single parameter procedure
create procedure cust_info
@id int
as
begin
    select * from customers where CustomerID=@id
end
exec cust_info 2
--example of multiple parameter
select * from products
create or alter procedure product_info
@p int,
@ct varchar(20)
as
begin
    select productname,price,customer_type
    from products where price >@p and customer_type=@ct
end
exec product_info 60,'customer'
--default parameter

create or alter procedure highproductprice
@p int  =2000
as 
begin
    select productname,price from products where price>@p
end
exec highproductprice
select * from sys.procedures
exec sp_helptext 'highproductprice'
drop procedure product_info
--create a procedure to display products with there category name
create procedure product_info
--@pname varchar(20)
--@catname varchar(20)
@cat_id int
as
begin
    select p.productname,c.categoryname from Products p inner join Categories c
    on p.CategoryID=c.CategoryID
    where c.CategoryID=@cat_id
end
exec product_info 2

--create procedure to display a particular product using product id
create procedure product_information
@id int
as
begin
    select * from Products where ProductID=@id
end
exec product_information 102
select * from Products

--create procedure to display customers based on city
create or alter procedure customer_info
@City varchar(30)
as
begin
    select * from customers where City=@city
    --group by city
end

exec customer_info 'pune'
select * from OrderDetails
select * from products
create or alter procedure total_quantity
@pid int
as
begin
    select quantity
    from orderdetails
    where orderid=@pid
end
exec total_quantity 1004
---cte example
-- WITH shipped AS ( ... ),
--      totals AS ( ... )
-- then join Employees to both
with shipped_orders_cte as(
    select e.emp_id ,count(o.order_id) as shipped_orders from employees e inner join orders            o on                     
    e.emp_id=o.emp_id
    where o.status='Shipped'
    group by e.emp_id),
revenue_cte as (
     select e.emp_id, sum(o.order_total) as revenue  from employees e join orders o on                                      e.emp_id=o.emp_id
  group by e.emp_id)
select e.first_name,s.shipped_orders,r.revenue 
from employees e join shipped_orders_cte s on s.emp_id=e.emp_id
join revenue_cte r on r.emp_id=e.emp_id
order by r.revenue desc


--orders per month
-- MONTH(order_date) extracts the month number (a helper this site adds to SQLite)
select month(order_date) as order_month,count(*) as orders
from orders
group by month(order_date)
order by month(order_date) desc;


create view product_inform as
select productname,price from products where customer_type='primium customer'
select * from product_inform

select * from product_inform where price>20000;
select * from orders ,customers
create view old_order_data as
select c.customername,o.orderdate from orders o join customers c on o.CustomerID=c.CustomerID
where since

----cte------------(common table expression-helps you to write complex sql querys
---in simple readable way it create temporary name result set that you can use in the single sql statement immediately)
---syntax--with cte_name as 
--              (select col1,col2 from table)
--select * from cte_name
with expensive_product as
(select productid,productname,price from Products where price>2000)
select * from expensive_product
--calculate 10% discount for each product and show final bill
with final_bill as
(select productname,price,price*0.10 as discount from products)
select productname,price,discount,price-discount as bill from final_bill



select * from Categories

--find categories whos avg product price is above 2000
with high_price_cat as
(select c.categoryname,avg(p.price)as avg_price
from categories c join products p on c.categoryid=p.categoryid
group by c.categoryId,c.categoryname having avg(p.price)>2000)
select * from high_price_cat
--display category with more than two products
with cat_product as
( select c.CategoryID,c.categoryname,countp.qu) as total from OrderDetails
group by CategoryID,CategoryName having count(*)>=1)
select * from cat_product;

select * from products,categories
with dis_max_product as
(select categoryname,count(categoryid) as total from categories group by CategoryID,categoryname)
select * from dis_max_product;
--lst 2 days total order
with last_two_days_total as
(select od.ProductID,od.quantity as total,o.since_time from OrderDetails od full join orders o on od.OrderID=o.OrderID
where o.since_time='early orders'
group by  od.ProductID,o.since_time,od.quantity   )
select * from last_two_days_total;





with two_days as
(select od.ProductID,od.quantity as total,o.since_time,
case
    when o.since_time='early_orders'then od.quantity
    else 0
end as early_total
from OrderDetails od full join orders o on od.OrderID=o.OrderID)
select * from two_days;
select * from products,categories
create or alter  view total_orders as
select p.productname,p.customer_type ,c.categoryname from products p join categories c on p.CategoryID=c.CategoryID
where customer_type='primium customer'
select * from total_orders
--price according to each category
create or alter  view total_price as
select c.categoryname,sum(p.price) as total ,p.customer_type from products p join categories c on p.CategoryID=c.CategoryID
group by c.categoryname,p.customer_type
select * from total_price
 with total_price as(select c.categoryname,sum(p.price) as total,p.customer_type from products p join  Categories c on p.categoryid=c.categoryid
 group by c.categoryname,p.customer_type)
 select * from total_price

 select * from Categories,customers
 
select * from OrderDetails
select * from Orders,Customers
select * from Products
select * from Customers
select * from Categories
--for particular person
create or alter view person_detail as
select o.orderid,c.customername,sum(o.CustomerID) as  total from Orders o join Customers c on o.customerid=c.customerid
where customername='Amit'
group by customername, o.orderid
select * from person_detail

----windows function 
INSERT INTO Products (ProductID, ProductName, Price, CategoryID)
VALUES
-- Electronics
(109, 'Keyboard',1000, 1),
(110, 'Mouse',500, 1),
(111, 'Monitor',5000, 1),
(112, 'Webcam',1000, 1),
(113, 'USB Cable',500, 1),

-- Clothing
(114, 'Shirt',1000, 2),
(115, 'Jeans Premium',2000, 2),
(116, 'Trousers',1000, 2),
(117, 'Jacket',3000, 2),

-- Furniture
(118, 'Study Table',5000, 3),
(119, 'Bookshelf',3000, 3),
(120, 'Small Table',3000, 3);
select * from products
--a windows fun perform calculation on group of related rows without combining them into a single row
--syntax 
--select column_name
--windows function over
--(
--partion by  column name 
--order by column name
--)as result
--from tablename


--over--the over clause tells sql server which row sould be consider for windows calculation
--example--
select productname,avg(price) over() as average_product_price from products  
select * from products
---partition by
--divides the data into seprate groups
select productname,categoryid ,avg(price) over(partition by categoryid) as cat_price from products  
---order by
--defines the sequence in which rows are consider
select productname,price,row_number() over(order by price desc)as row_num from products
--types of windows function
--1)ranking function-assign a position or a rank to each row based on the specified order
--1>row_number()-assign uniq sequential number to every row 
--note-rownumber always give a uniq number even when two product has same price
--example-display all products with rownumber based on there price highest to lowest
select productname,price,row_number() over(order by price desc)as row_num from products

--2>rank()-assign ranks to rows based on there value if two rows has same value they recieve the same rank
--the next is skipped
--example
select productname,price,rank() over(order by price desc)as ranked from products

--3>dense_rank()works similer to rank() but do not skipped rank
--example
select productname,price,dense_rank() over(order by price desc)as dense_ranked from products

--2)aggregate windows function-this function perform calculatons across rows without removing individual row 
--sum(),avg(),mean(),max(),count()
--display total price of all proocucts

select productname,price, sum(price)over () as total_price from Products
--display total product price category wise
select * from Categories,products
 select c.categoryname,p.price ,
 sum(p.price) over (partition by c.categoryid) as total_price from Categories c left join Products p on c.CategoryID=p.CategoryID

 --display the maximum category price in each caytegory
  select c.categoryname,p.price ,
 max(p.price) over (partition by c.categoryid) as max_price from Categories c left join Products p on c.CategoryID=p.CategoryID
 --display min price of category
 select c.categoryname,p.price ,
 min(p.price) over (partition by c.categoryid) as min_price from Categories c left join Products p on c.CategoryID=p.CategoryID
 --display avg price of category
 select c.categoryname,p.price ,
 avg(p.price) over (partition by c.categoryid) as avg_price from Categories c left join Products p on c.CategoryID=p.CategoryID




/--3)offset function -helps us access values  from previous and next rows-
--1>lag()-lag retrives the values from previous row 
-- quetion--display the prevoius product price based on product id
select productid,productname,price ,lag(price) over (order by productid) from products
--2>lead()-it retrives the value from next row
--display the next product price

select productid,productname,price ,lead(price) over (order by productid) from products
select productid,productname,price ,lead(price) over (partition by productname order by productid ) from products
where productname='Laptop'
--find the second highest prized product using dense rank()
with second_highest as
(select productname,price, dense_rank() over (order by price desc)as rnk from products)
select * from second_highest where rnk=2

--find the highest price product in each category
select * from products,Categories
with hp as
(select c.categoryname,p.price,row_number() over (partition by c.categoryname order by c.categoryid desc) rnk
from  Categories c left join Products p on c.CategoryID=p.CategoryID)
select * from hp where rnk =1

--display customer order number
select customerid,orderdate, row_number() over (partition by customerid order by orderdate) from orders

select * from orders

select productname,
, dense_rank() over (order by price desc)as rnk from orders

--commit rollback and trcnsaction
--1)transaction=a transction is a group of sql statment that execute as a single unit of work either all statements execute successufully or none of them applied 
--bank money transfer if rahul transfer 5000 to amit
--then two operation arerequired
--1) deduct 5k from rahul account 2) add 5k to amit account
--if money is deducted from rahuls account but not added to amit account the transactio is incomlpleted
--types of transaction command 1) begin->start trasaction 2)commit-> permanantly save changes3)rollbackk-> cancel changes
--1)begin transaction and commit example=
select * from Products
begin transaction
update products set price=600
where productid=101
update products set price=700
where productid=102
commit transaction

begin transaction
update products set price=800
where productid=101
update products set price=100
where productid=102
rollback transaction

update products set price=100
where productid=102
rollback transaction
create  table bankaccount( accountid int primary key,accountname varchar(20),balance decimal(10,2))
insert into bankaccount(accountid,accountname,balance) values(1,'rahul',200000),(2,'amit',150000)
select * from bankaccount
update bankaccount set balance=15000
where accountid=2
begin transaction
update bankaccount set balance=balance-5000
where accountid=1
update bankaccount set balance=balance+5000
where accountid=2
commit transaction
begin transaction
update bankaccount set balance=balance+5000
where accountid=1
rollback transaction
--diffrance between rollback and commit
--1) save changes permanatly                1) cancel uncommited changes
--2)cannot undo using the same rollback     2)restore the previous transaction
--3)used when operations succed             3)used when operation failed or need cancellation