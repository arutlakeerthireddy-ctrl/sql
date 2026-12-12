-- Active: 1791225070337@@127.0.0.1@3307@cinema_db
CREATE DATABASE IF NOT EXISTS cinema_db; 
USE cinema_db;
CREATE TABLE movie_tickets ( ticket_id INT PRIMARY KEY AUTO_INCREMENT,ticket_code VARCHAR(20) NOT NULL UNIQUE,movie_name VARCHAR(100) NOT NULL,language VARCHAR(15) NOT NULL,theatre VARCHAR(50) DEFAULT 'PVR',seat_no VARCHAR(5) NOT NULL,show_date DATE NOT NULL,price DECIMAL(6,2) CHECK (price > 0),discount DECIMAL(6,2),customer_name VARCHAR(50), status VARCHAR(15)  DEFAULT 'Booked' );
INSERT INTO movie_tickets  (ticket_code, movie_name, language, theatre, seat_no,   show_date, price, discount, customer_name, status) VALUES  ('TKT1001', 'Pushpa 2', 'Telugu', 'PVR', 'A12', '2026-12-20', 250, NULL, 'Ravi',    'Booked'),  ('TKT1002', 'Kalki 2898 AD', 'Telugu', 'AMB Cinemas', 'B05', '2026-12-21', 300,    50, 'Sneha', 'Booked'),  ('TKT1003', 'Devara', 'Telugu', 'INOX', 'C10', '2026-12-22', 220, NULL, 'Kiran',    'Used'),  ('TKT1004', 'Salaar', 'Telugu', 'Prasads IMAX', 'D07', '2026-12-22', 450, 0,    'Anil', 'Booked'),  ('TKT1005', 'Jawan', 'Hindi', 'PVR', 'E15', '2026-12-23', 280, 30, 'Priya',    'Cancelled'),  ('TKT1006', 'Animal', 'Hindi', 'INOX', 'F02', '2026-12-23', 260, NULL, NULL,    'Booked'),  ('TKT1007', 'Leo', 'Tamil', 'Asian Cinemas', 'A01', '2026-12-24', 180, NULL,    'Teja', 'Used'),  ('TKT1008', 'Jailer', 'Tamil', 'Sudarshan 35mm', 'B11', '2026-12-24', 150, 20,    'Mahesh', 'Booked'),  ('TKT1009', 'Kantara', 'Kannada', 'PVR', 'C06', '2026-12-25', 320, NULL,    'Divya', 'Booked'),  ('TKT1010', 'Lucky Baskhar', 'Telugu', 'AMB Cinemas', 'D12', '2026-12-26', 350,    0, NULL, 'Cancelled');
INSERT INTO movie_tickets  (ticket_code, movie_name, language, theatre, seat_no,   show_date, price, discount, customer_name, status) VALUES  ('TKT1011', 'Pushpa 2', 'Telugu', 'Prasads IMAX', 'A05', '2026-12-26', 600, 100,    'Harsha', 'Booked'),  ('TKT1012', 'Pushpa 2', 'Telugu', 'INOX', 'B09', '2026-12-27', 270, NULL,    'Lavanya', 'Booked'),  ('TKT1013', 'Kalki 2898 AD', 'Telugu', 'PVR', 'C14', '2026-12-27', 310, NULL,    'Nikhil', 'Used'),  ('TKT1014', 'Devara', 'Telugu', 'Asian Cinemas', 'D03', '2026-12-28', 200, 25,    'Swathi', 'Booked'),  ('TKT1015', 'Salaar', 'Telugu', 'AMB Cinemas', 'E08', '2026-12-28', 380, NULL,    'Rohit', 'Cancelled'),  ('TKT1016', 'Jawan', 'Hindi', 'Prasads IMAX', 'F10', '2026-12-29', 520, 70,    'Anitha', 'Booked'),  ('TKT1017', 'Animal', 'Hindi', 'PVR', 'A09', '2026-12-29', 290, NULL, 'Karthik',    'Used'),  ('TKT1018', 'Leo', 'Tamil', 'INOX', 'B02', '2026-12-30', 240, 0, 'Pooja',    'Booked'),  ('TKT1019', 'Jailer', 'Tamil', 'AMB Cinemas', 'C07', '2026-12-30', 330, NULL,    NULL, 'Booked'),  ('TKT1020', 'Kantara', 'Kannada', 'Sudarshan 35mm', 'D01', '2026-12-31', 140,    NULL, 'Ramesh', 'Booked'),  ('TKT1021', 'Lucky Baskhar', 'Telugu', 'PVR', 'E11', '2026-12-31', 340, 40,    'Sandeep', 'Booked'),  ('TKT1022', 'Pushpa 2', 'Telugu', 'Asian Cinemas', 'F06', '2027-01-01', 210,    NULL, 'Aravind', 'Cancelled'),  ('TKT1023', 'Kalki 2898 AD', 'Telugu', 'Prasads IMAX', 'A15', '2027-01-01', 650,    150, 'Manasa', 'Booked'),  ('TKT1024', 'Devara', 'Telugu', 'PVR', 'B13', '2027-01-02', 260, NULL, 'Naveen',    'Used'),  ('TKT1025', 'Salaar', 'Telugu', 'Sudarshan 35mm', 'C02', '2027-01-02', 160, 10,    'Bhavana', 'Booked');
/*1 Display all columns and all rows of the table.*/
select*from movie_tickets;
select count(*) from movie_tickets;
/*Show ticket_code, price, and the cost of 2 tickets (price multiplied by 2) as cost_for_two.*/
select ticket_code,price, (price*2) as cost_for_two from movie_tickets;
/*Show ticket_code, movie_name and price of tickets priced above 300.*/
select ticket_code,movie_name,price from movie_tickets where price>300;
/*Show ticket_code, movie_name and customer_name of all Cancelled tickets.*/
select ticket_code,movie_name,customer_name from movie_tickets where status='cancelled';
/*Show ticket_code, movie_name and language of tickets that are not in Telugu.*/
select ticket_code,movie_name,language from movie_tickets where language!='Telugu';
/*Show movie_name and price of tickets priced between 200 and 300 (both included).*/
select movie_name,price from movie_tickets where price between 200 and 300;
/*Show movie_name and price of tickets that are not priced between 200 and 300.*/
select movie_name,price from movie_tickets where price not between 200 and 300;
/*Show ticket_code, movie_name and theatre of tickets booked in PVR or INOX.*/
select ticket_code,movie_name,theatre from movie_tickets where theatre in('pvr','inox'); 
/*Show ticket_code and theatre of tickets that are not in PVR, INOX or AMB Cinemas.*/
select ticket_code,theatre from movie_tickets where theatre not in('pvr','inox','amb');
/* Show ticket_code, movie_name and customer_name of tickets where the customer name is missing.*/
select ticket_code,movie_name,customer_name from movie_tickets where customer_name is null;
/*Show ticket_code and discount of tickets that have a discount value stored. */
select ticket_code,discount from movie_tickets where discount is not null;
/*Show ticket_code and movie_name of tickets whose movie name starts with the letter P.*/
select ticket_code,movie_name from movie_tickets where movie_name like 'p%';
/*List the unique theatres present in the table.*/
select distinct theatre from movie_tickets;
/*Show ticket_code, movie_name and price of all tickets from the lowest price to the highest price.*/
select ticket_code,movie_name,price from movie_tickets order by price ;
/* In one query show the total number of tickets (total_tickets), the highest price (highest_price) and the lowest price (lowest_price). */
select count(*) as total_tickets,max(price) as highest_price,min(price) as lowest_price from movie_tickets;
/*Show ticket_code, movie_name and customer_name of tickets whose status is Used.*/
select ticket_code,movie_name,customer_name from movie_tickets where status='used';
/*Show ticket_code, movie_name and price of tickets priced 200 or less.*/
select ticket_code,movie_name,price from movie_tickets where price<=200;
/*Show ticket_code, movie_name and theatre of the first 5 tickets in the table.*/
select ticket_code,movie_name,theatre from movie_tickets limit 5;
/*Show the total of all ticket prices as total_revenue. */
select sum(price) as total_revenue from movie_tickets;
/*Show ticket_code, movie_name and price of Tamil tickets that are Booked.*/
select ticket_code,movie_name,price from movie_tickets where status='booked' and language='tamil';