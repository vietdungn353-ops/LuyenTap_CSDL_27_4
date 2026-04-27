create database bt27_4;
use bt27_4;

create table customers(
	id_customer int primary key auto_increment, 
    full_name varchar(50), 
    phone varchar(15), 
    address varchar(100), 
    customer_type enum ('Normal','VIP')
);

create table products(
	 id_product int primary key auto_increment, 
     product_name varchar(50), 
     category varchar(50), 
     price decimal(10,2), 
     stock int check( stock>=0)
);

create table orders(
	id_order int primary key auto_increment, 
    customer_id int, 
    foreign key (customer_id) references customers(id_customer),
    order_date date, 
    status enum ('completed', 'cancelled')
);

create table order_details(
	id_order_detail int primary key auto_increment, 
    order_id int, 
    foreign key (order_id) references orders(id_order),
    product_id int, 
    foreign key (product_id) references products(id_product),
    quantity int check(quantity > 0), 
    total_price decimal(12,2) check(total_price > 0)
);

insert into customers(full_name, phone, address, customer_type)
values
		('Nguyen Van A', '0901111111', 'Ha Noi', 'VIP'),
		('Tran Thi B', '0902222222', 'Hai Phong', 'Normal'),
		('Le Van C', '0903333333', 'Da Nang', 'VIP'),
		('Pham Thi D', '0904444444', 'Nam Dinh', 'Normal'),
		('Hoang Van E', '0905555555', 'Hue', 'Normal'),
		('Do Thi F', '0906666666', 'Can Tho', 'Normal'),
		('Vu Van G', '0907777777', 'Hai Duong', 'Normal');

insert into products(product_name, category, price, stock)
values
		('iPhone 14', 'Dien thoai', 18000000, 5),
		('Samsung S23', 'Dien thoai', 16000000, 7),
		('Xiaomi 13', 'Dien thoai', 12000000, 10),
		('MacBook Air M2', 'Laptop', 28000000, 3),
		('Dell XPS 13', 'Laptop', 25000000, 4),
		('Asus Vivobook', 'Laptop', 19000000, 2),
		('AirPods Pro', 'Phu kien', 5000000, 8),
		('Chuot Logitech', 'Phu kien', 700000, 15),
		('Ban phim Co', 'Phu kien', 1500000, 6),
		('Sac Du Phong', 'Phu kien', 900000, 0);

insert into orders(customer_id, order_date, status)
values
		(1, '2026-04-01', 'completed'),
		(2, '2026-04-03', 'completed'),
		(3, '2026-04-05', 'cancelled'),
		(4, '2026-04-08', 'completed'),
		(5, '2026-04-10', 'completed');

insert into order_details(order_id, product_id, quantity, total_price)
values
		(1, 1, 1, 18000000),
		(1, 7, 1, 5000000),
		(1, 8, 2, 1400000),
		(2, 2, 1, 16000000),
		(2, 9, 1, 1500000),
		(3, 4, 1, 28000000),
		(3, 7, 1, 5000000),
		(4, 3, 1, 12000000),
		(4, 8, 1, 700000),
		(4, 10, 1, 900000),
		(5, 5, 1, 25000000),
		(5, 6, 1, 19000000);

select sum(od.total_price) as tong_doanh_thu
from orders o
join order_details od
on o.id_order = od.order_id
where o.status = 'completed';

select category as ten_danh_muc,
       count(*) as so_luong_sp,
       avg(price) as gia_trung_binh
from products
group by category;

select c.full_name, sum(od.total_price) as tong_tien_da_chi
from customers c
join orders o
on c.id_customer = o.customer_id
join order_details od
on o.id_order = od.order_id
where o.status = 'completed'
group by c.id_customer, c.full_name
having sum(od.total_price) > 500000;

select product_name, price
from products
where price > (
    select avg(price)
    from products
);

