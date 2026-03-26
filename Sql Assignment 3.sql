create database pwassignment_3;
create table customers
(CustomerID int,
CustomerName varchar(50),
city varchar(50));
select * from customers;
insert into customers
values
(1, "john Smith", "New York"),
(2, "Mary Johnson", "Chicago"),
(3, "Peter Adams", "Los Angeles"),
(4, "Nancy Miller", "Houston"),
(5, "Robert White", "Miami");
select * from customers;

create table orders
(OrderID int,
CustomerID int,
OrderDate date,
Amount int);
select * from orders;

insert into orders
values
(101, 1, 20241001, 250),
(102, 2, 20241005, 300),
(103, 1, 20241007, 150),
(104, 3, 20241010, 450),
(105, 6, 20241012, 400);
select * from orders;

create table Payment
(PaymentID char(4),
customerId int,
PaymentDate date,
Amount int);
Insert into Payment
values
("P001", 1, 20241002, 250),
("P002", 2, 20241006, 300),
("P003", 3, 20241011, 450),
("P004", 4, 20241015, 200);
select * from Payment;

create table Employees__
(EmployeeID int,
EmployeeName varchar(50),
ManagerID int);
select * from Employees__;
Insert into Employees__(EmployeeID, EmployeeName)
values
(1, "Alex Green");
select * from Employees__;

Insert into Employees__
values
(2, "Brian Lee", 1),
(3, "Carol Ray", 1),
(4, "David Kim", 2),
(5, "Eva Smith", 2);

use pwassignment_3;
select * from Employees__;

### Question no. 1 Retrieve all customers who have placed at least one order. 
select distinct * from customers c
inner join orders o 
on c.CustomerID = o.CustomerID;

### Question no. 2 Retrieve all customers and their orders, including customer who have not placed any orders.
select * from customers c 
left join orders o 
on c.customerID = o.customerID;

### Question no. 3 Retrieve all orders and their corresponding customers, including orders placed by unknown customer. 
select * from customers c
right join orders o
on c.customerID = o.customerID;

### Question no. 4 Display all customers and orders, whether matched or not.  
select * from customers c 
left join orders o
on c.customerID = o.customerID
union
select * from customers c 
right join orders o 
on c.customerID = o.customerID;

### Question no. 5 Find customers who have not placed any orders. 
select * from customers c 
left join orders o
on c.customerID = o.customerID
where o.customerId  is Null;

### Question no 6 Retrieve customers who made payments but did not place any orders. 
select * from customers c 
inner join payment p 
on c.customerID = p.customerID
left join orders o
on p.customerID = o.customerID
where o.customerID = Null;

### Question no. 7 Generate a list of all possible combinations between customers and orders. 
select * from customers c
left join orders o 
on c.customerId = o.customerID;

### Question no. 8 show all customers along with order and payment amount in one table. 
select c.CustomerId, OrderID, paymentID, o.Amount, p.Amount from customers c
join orders o
on c.CustomerID = o.CustomerID 
join payment p
on o.CustomerID = p.CustomerID;

### Question no. 9 Retrieve all customers who have both placed orders and made payments. 
select c.CustomerID, c.CustomerName, OrderID, PaymentID, o.Amount, p.amount from customers c
Inner join orders o 
on c.CustomerID = o.CustomerID 
inner join payment p
on o.CustomerID = p.CustomerID;