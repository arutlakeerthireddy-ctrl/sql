-- Active: 1791225070337@@127.0.0.1@3307@lab_set4
create database lab_set4;
use lab_set4;
create table author(author_id int PRIMARY key,author_name VARCHAR(40) not null,country VARCHAR(30),birth_year int);
create table book(book_id int PRIMARY key,title varchar(50) not null,genre VARCHAR(20),price DECIMAL(8,2) check(price>0),published_year int,author_id int, FOREIGN key(author_id) REFERENCES author(author_id));
insert into author values(1,'r.k. narayan','india',1906),(2,'chetan bhagat','india',1974),(3,'j.k.rowling','uk',1965),(4,'paulo coelho','brazil',1947),(5,'dan brown','usa',1964),(6,'sudha murty','india',1950);
insert into book values(11,'malgudi days','fiction',250,1943,1),(12,'the guide','fiction',300,1958,1),(13,'five point someone','fiction',199,2004,2),(14,'harry potter','fantasy',499,1997,3),(15,'the alchemist','fiction',350,1988,4),(16,'wise and otherwise','non-fiction',275,2002,6);
select*from author;
select*from book;
alter table book add stock int;
update book set price=249 where book_id=13;
select*from book where price between 200 and 400 and title like 'the%';
select title,price from book order by price desc limit 3;
select a.author_name,count(b.book_id) as total_count,sum(b.price) as total_price from author a join book b on a.author_id=b.author_id group by a.author_id,b.author_id having total_price>300;
select b.title,a.author_name ,a.country from author a join book b on a.author_id=b.author_id;
select a.author_name,count(b.book_id) as book_count from author a left join book b on a.author_id=b.author_id group by a.author_id,b.author_id order by book_count desc;
SELECT title, author_id, price FROM book b WHERE price > (SELECT AVG(price) FROM book WHERE author_id = b.author_id);
select a.author_name,b.title,b.price from author a join book b on a.author_id=b.author_id where b.price=(select max(b2.price) from book b2 where b2.author_id=b.author_id);