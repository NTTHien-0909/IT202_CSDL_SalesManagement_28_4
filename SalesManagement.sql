create database SalesManagement;

use  SalesManagement;

create table customer (
	customer_id int primary key auto_increment,
    full_name varchar(100),
    email varchar(100),
    phone varchar(15),
    address varchar(255)
);

create table product (
	product_id int primary key auto_increment,
    name varchar(100),
    manufacturer varchar(100),
    price decimal(10, 2),
    stock int
);

create table order_customer (
	order_id int primary key auto_increment,
    order_date date,
    total_amount decimal(10, 2),
    customer_id int,
    foreign key(customer_id) references customer(customer_id)
);

create table order_detail (
	order_id int,
    product_id int,
    quantity int,
    price_at_time decimal(10, 2),
    primary key (order_id, product_id),
    foreign key(order_id) references order_customer(order_id),
    foreign key(product_id) references product(product_id)
);

alter table order_customer
add note text;

alter table product
change manufacturer nha_san_xuat varchar(100);

insert into customer (full_name, email , phone, address)
values
('Nguyễn A','a@gmail.com', '0123456789','TPHCM'),
('Trần b', 'b@gmail.com', null, 'HN'),
('Lê C', 'c@gmail.com', '0987654321', 'DN'),
('Phạm D', 'd@gmail.com', '0123987654', 'TPHCM'),
('Hoàng E', 'e@gmail.com', '0128723484', 'HN');

insert into product (name, nha_san_xuat , price, stock)
values
('Macbook Air M2','Apple', 20000000,10),
('iPhone 14 plus', 'Apple', 18000000, 15),
('SSD Samsung', 'Samsung', 15000000, 20),
('RAM Kingston', 'Kingston', 800000, 25),
('laptop Dell', 'Dell', 15000000, 5);

insert into order_customer (order_date, total_amount, customer_id)
values
('2024-01-01', 0 ,1 ),
('2024-01-02', 0 ,2 ),
('2024-01-03', 0 ,3 ),
('2024-01-04', 0 ,1 ),
('2024-01-05', 0 ,4 );

insert into order_detail
values
(1, 1, 1 , 20000000 ),
(1, 3, 2 ,15000000 ),
(2, 2, 1, 18000000 ),
(3, 4, 2 , 800000 ),
(4, 5, 1 , 15000000 );

drop table order_detail;
drop table order_customer;

set sql_safe_updates = 0;
update product 
set price = price * 1.1
where nha_san_xuat = 'Apple';

delete from customer
where phone is null;

select * from product 
where price between 10000000 and 20000000;

select * from order_customer
where order_id = 1;

select order_id, order_date from order_customer
where customer_id in (
	select customer_id from customer
    where address = 'TPHCM'
);