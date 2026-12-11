-- Active: 1791225070337@@127.0.0.1@3307@hcl
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    ProductName VARCHAR(50),
    Quantity INT,
    Price DECIMAL(10,2),
    OrderDate DATE,
    DeliveryDate DATE,
    Status VARCHAR(20)
);
INSERT INTO Orders
(OrderID, CustomerName, ProductName, Quantity, Price, OrderDate, DeliveryDate, Status)
VALUES
(1001, 'Ramesh Gupta', 'Laptop', 1, 55000, '2024-01-05', '2024-01-10', 'Delivered'),

(1002, 'Sunita Verma', 'Mobile Phone', 2, 15000, '2024-01-08', '2024-01-12', 'Delivered'),

(1003, 'Arjun Mehta', 'Headphones', 3, 1500, '2024-01-10', NULL, 'Pending'),

(1004, 'Kavita Joshi', 'Keyboard', 1, 800, '2024-01-12', '2024-01-15', 'Delivered'),

(1005, 'Rohit Malhotra', 'Monitor', 2, 9000, '2024-01-15', NULL, 'Cancelled'),

(1006, 'Priya Chawla', 'Laptop', 1, 60000, '2024-01-18', '2024-01-25', 'Delivered'),

(1007, 'Sandeep Rao', 'Mouse', 5, 400, '2024-01-20', '2024-01-22', 'Delivered'),

(1008, 'Nisha Kapoor', 'Mobile Phone', 1, 18000, '2024-01-22', NULL, 'Pending'),

(1009, 'Vivek Anand', 'Tablet', 2, 12000, '2024-01-25', '2024-01-29', 'Delivered'),

(1010, 'Ritu Bansal', 'Headphones', 4, 1600, '2024-01-28', '2024-02-02', 'Delivered'),

(1011, 'Manish Tiwari', 'Keyboard', 3, 750, '2024-02-01', NULL, 'Cancelled'),

(1012, 'Shalini Pillai', 'Monitor', 1, 8800, '2024-02-03', '2024-02-08', 'Delivered'),

(1013, 'Ajay Kulkarni', 'Laptop', 2, NULL, '2024-02-05', NULL, 'Pending'),

(1014, 'Deepika Rao', 'Mouse', 10, 380, '2024-02-08', '2024-02-10', 'Delivered'),

(1015, 'Farhan Ali', 'Tablet', 1, 11500, '2024-02-10', '2024-02-14', 'Delivered'),

(1016, 'Geeta Suresh', 'Mobile Phone', 3, 16000, '2024-02-12', '2024-02-18', 'Delivered'),

(1017, 'Harish Nanda', 'Headphones', 2, 1550, '2024-02-15', NULL, 'Pending'),

(1018, 'Ismail Khan', 'Keyboard', 5, 820, '2024-02-18', '2024-02-20', 'Delivered'),

(1019, 'Jyothi Reddy', 'Monitor', 1, NULL, '2024-02-20', NULL, 'Pending'),

(1020, 'Kunal Saxena', 'Laptop', 1, 58000, '2024-02-22', '2024-02-28', 'Delivered');
select*from orders;
select productname from orders where price between 10000 and 20000;

select*from orders where price between 10000 and 20000;
select*from orders where price between 10000 and 20000 ORDER BY orderdate desc;
select*from orders where customername between 'a' and 'r';
select CustomerName, ProductName from orders where price not between 10000 and 30000;

select*from orders where customername like 's%';
select*from orders where customername like '%i';
select*from orders where customername like '%i%';
select*from orders where customername like '_______';
select*from orders where customername like'__n__e__a%';
select*from orders where customername not like 's%';
select*from orders where productname='laptop';
select*from orders where productname in ('laptop','monitor','keyboard');
select*from orders where orderid=1001 and price=55000.00;
select*from orders where not orderid in (1001,1016,1019,1008);
select*from orders where not orderid=1001 and not productname='mouse';
select*from orders where customername like 's%a';

select*from orders where customername not like 'a%' and customername not like 'k%';

select*from orders where customername like '_a%';
select*from orders where productname like 'm%' and price>5000;
select*from orders where customername like 'r%' or customername like 's%' or customername like 'k%';
select count(customername) from orders;
select max(customername) from orders;
select sum(customername) from orders;
select count(*) from orders;
