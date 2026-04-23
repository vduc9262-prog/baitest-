create database baitest;

use baitest;


create table categories (
    category_id int primary key auto_increment not null,
    category_name varchar(100),
    description varchar(255)
);

create table book (
 book_id int primary key auto_increment not null,
 title varchar(100) not null,
 status int default(1),
 pubublish_date date,
 price DECIMAL(10,2),
 category_id INT,
 foreign key(category_id) references categories(category_id)

);

create table bookOrder (
order_id INT PRIMARY  KEY auto_increment NOT NULL,
customer_name varchar(100) NOT NULL,
book_id int,
foreign key (book_id) references book(book_id) ON DELETE CASCADE,
order_date date default (current_date),
delivery_date date
);


alter table book 
add author_name varchar (100) NOT NULL ;

alter table bookOrder
modify customer_name varchar(200) not null;

alter table BookOrder 
modify customer_name varchar(200) not null ,
add constraint delivery_date check (delivery_date >= order_date);

insert into categories 
values 
(null ,'IT & TeTech', 'Sách lập trình'),
(null,'Business' ,'Sách kinh doanh'),
(null ,'Novel', 'Tiểu thuyết'
);

insert into book (book_id,title,status,pubublish_date,price,category_id,author_name)
values 
(1,'Clean Code',1,'2020-05-10',500000,1,'Robert C.Martin'),
(2,'Đắc NhânTâm',0,'2018-08-20',150000,2,'Dale Carnrnegie'),
(3,'JavaScript Nâng cao',0,'2023-01-15',350000,1,'KyKyle Simpson'),
(4,'NhàGiảKim',0,'2015-11-25',120000,3,'Paulo Coelho');


insert into bookOrder 
values 
(101 ,'Nguyen Hai Nam' ,1,'2025-01-10','2025-01-15'),
(102, 'Tran Bao Ngoc',3,'2025-02-05', '2025-02-10'),
(103,'Le Hoang Yen',4, '2025-03-12',NULL);

update book
set price = 50000
where category_id = 1;

update bookOrder
set delivery_date = '2025-12-31'
where order_id = 103;

delete 
from bookOrder
where order_date < '2025-02-01';