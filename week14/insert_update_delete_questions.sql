-- INSERT

-- Q1. Insert a new category called 'Electronics'.
insert into categories (CartegoryNmae, Decription)
values ('electrionics', 'Electronik devices')

select * from categories;



-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.
insert into Suppliers(SuppliersID, SupplierNmae,
 ContactNmae, Address, City, PostalCode, County, Phone)
 VALUES (31, 'Tech Supplies', "null", "null", 
 "null", "null", "Germany", "null");
 select * from Suppliers where SupplierID=31;

-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.

insert into Orders(OrderID, CustomerID, EmployeeID,
OrderDate, ShipperID)
values (10445,
	(select CustomerId from Customer where CustomerName='aifreds Futterkiste'),
    1, curdate(), 3);

select * from Orders where OrderID=10445; 

    
-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.

update Customers 
set Country='sweden', City ='Stockholm'
where CustomerName = 'Around the horn' and CustomerId = 4;

select CustomerID, CustomerNmae, City Country
from customers where customerID = 4;


-- Q5. Increase the price of all products in the Dairy Products category by 100%.
update Products
set Price = Price * 2
where CategoryId = 
	(select CategoryID from Categories
    where CategoryName ='dairy products');
    
select ProductID, ProductNmae, Price from Products where CategoryID=4;


-- DELETE

-- Q6. Delete the category 'Electronics'.
set sql_safe_UPDATES=0;
delete from Categories
where CategoryNmae ='Electronics';

-- Q7. Delete orders for CustomerID = 69.
select customersID, CustomerNmae, City, country
from Customers where CustomerID=69;

select o.Orderıd, o.orderdate, count(od.orderdetailıd) as detailrows
from order o
join ordaerdatails as on od.orderid = o.orderıd
where o.Customerıd=69
group by o.orderıd, o.orderdate;



