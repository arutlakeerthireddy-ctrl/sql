DROP DATABASE IF EXISTS FreshMart;
CREATE DATABASE FreshMart;
USE FreshMart;

CREATE TABLE raw_bills (
    bill_no INT,
    customer_name VARCHAR(30),
    city VARCHAR(30),
    product VARCHAR(30),
    quantity INT,
    price INT,
    payment_mode VARCHAR(20)
);

INSERT INTO raw_bills VALUES
(1, 'ravi', 'Hyd', 'Rice', 2, 60, 'UPI'),
(2, 'SITA', 'wgl', 'Milk', 3, 30, 'Cash'),
(3, 'Kiran', 'HYD', 'Sugar', 1, 45, 'upi'),
(4, '  Priya ', 'Karimnagar', 'rice', 5, 60, 'Card'),
(2, 'Sita', 'Warangal', 'MILK', 3, 30, 'cash'),
(5, NULL, 'Hyderabad', 'Oil', 1, 150, 'UPI'),
(6, 'anil', 'WGL', 'Sugar', 2, NULL, 'Cash'),
(7, 'Meena', NULL, 'Milk', 4, 30, 'CARD'),
(8, 'Arjun', 'hyderabad', 'Oil', 2, 150, 'Upi'),
(1, 'ravi', 'Hyd', 'Rice', 2, 60, 'UPI'),
(9, 'DIVYA', 'KNR', 'SUGAR', 3, 45, 'Cash'),
(10, 'Suresh', 'WARANGAL', 'Rice', NULL, 60, 'UPI'),
(11, ' Kumar', 'hyd', 'milk', 2, 30, 'cash'),
(12, 'Sneha', 'knr', 'Rice', 4, NULL, 'card'),
(13, 'Mahesh', 'Wgl', 'oil', 1, 150, 'CASH'),
(8, 'ARJUN', 'HYD', 'OIL', 2, 150, 'UPI'),
(14, NULL, 'karimnagar', 'Sugar', 2, 45, 'UPI'),
(15, 'Raju', 'Hyderabad', 'Rice', 1, 60, 'Cash');

SELECT * FROM raw_bills;
create table staging_layer select*from raw_bills;
update staging_layer set customer_name=trim(customer_name);
select*from staging_layer;
update staging_layer set customer_name=coalesce(customer_name,'unkown');
update staging_layer set quantity=coalesce(quantity,0);
update staging_layer set price=COALESCE(price,0);
select*from staging_layer;
update staging_layer set customer_name=lower(customer_name);
select*from staging_layer;
update staging_layer set city=lower(city);
update staging_layer set city=replace(city,'hyd','Hyderabad');
update staging_layer set city=replace(city,'wgl','Warangal');
update staging_layer set city=replace(city,'knr','karimnagar');
update staging_layer set city=coalesce(city,'unknown');
select*from staging_layer;
update staging_layer set city=replace(city,'Hyderabaderabad','Hyderabad');
update staging_layer set city=replace(city,'Hyderabaderabad','Hyderabad');

select * from staging_layer;
update staging_layer set city=replace(city,'warangal','Warangal');
update staging_layer set city=replace(city,'karimnagar','Karimnagar');
select * from staging_layer;
update staging_layer set product=lower(product);
select * from staging_layer;
update staging_layer set payment_mode=upper(payment_mode);
select * from staging_layer;

select distinct * from staging_layer;
select * from staging_layer;
create table abcd1 select distinct *from staging_layer;
select*from abcd1;
create table dataware_house select* from abcd1;

select*from dataware_house;
update dataware_house set price=45 where bill_no=6;
select*from datawarehouse;
update dataware_house set price=60 where bill_no=12;
select*from datawarehouse;
delete from dataware_house where bill_no=10;
select*from dataware_house;
ALTER TABLE dataware_house
ADD COLUMN amount INT;
update dataware_house set amount=quantity*price ;

SELECT COUNT(*) AS total_bills
FROM datawarehouse;
select sum(amount) as total_amount from dataware_house;
drop table datawarehouse;
drop table abcd;
