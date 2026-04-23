create database salesmanagement;
use salesmanagement;
create table users (
    user_id varchar(5) primary key,
    user_name varchar(100) not null,
    user_email varchar(100) not null unique,
    user_phone varchar(15) not null unique
);
create table products (
    product_id varchar(5) primary key,
    product_name varchar(150) not null,
    product_price decimal(10,2) not null,
    stock_quantity int not null
);
create table orders (
    order_id int primary key auto_increment,
    user_id varchar(5) not null,
    order_date date not null,
    total_price decimal(10,2) not null,
    order_status varchar(20) not null,
    foreign key (user_id) references users(user_id)
);
create table order_details (
    order_detail_id int primary key auto_increment,
    order_id int not null,
    product_id varchar(5) not null,
    quantity int not null,
    unit_price decimal(10,2) not null,
    foreign key (order_id) references orders(order_id) on delete cascade,
    foreign key (product_id) references products(product_id)
);


INSERT INTO Users VALUES
('U001','Nguyễn Văn An','an.nguyen@gmail.com','0912345678'),
('U002','Trần Thị Bích','bich.tran@gmail.com','0923456789'),
('U003','Lê Hoàng Minh','minh.le@gmail.com','0934567890'),
('U004','Phạm Thu Hà','ha.pham@gmail.com','0945678901'),
('U005','Võ Quốc Huy','huy.vo@gmail.com','0956789012');
INSERT INTO Products VALUES
('P001','Áo thun nam',199000,50),
('P002','Quần jean nữ',399000,40),
('P003','Giày sneaker',899000,30),
('P004','Túi xách thời trang',599000,20),
('P005','Đồng hồ đeo tay',1299000,15);
INSERT INTO Orders(user_id,order_date,total_price,order_status) VALUES
('U001','2025-03-01',398000,'Completed'),
('U002','2025-03-02',899000,'Completed'),
('U003','2025-03-03',399000,'Processing'),
('U001','2025-03-04',2598000,'Cancelled'),
('U004','2025-03-05',1797000,'Pending');
INSERT INTO Order_Details(order_id,product_id,quantity,unit_price) VALUES
(1,'P001',2,199000),
(2,'P003',1,899000),
(3,'P002',1,399000),
(4,'P005',2,1299000),
(5,'P004',3,599000);

update users set user_phone = '096532628' where user_id = 'U003';
update orders set order_status = 'cancelled' where order_id = 3;
delete from orders where order_status = 'cancelled' and order_date < '2025-03-04';

select order_id, order_date, order_status
from orders
where order_status = 'completed' and order_date > '2025-03-01';
-- thông tin người dùng có số điện thoại bắt đầu bằng 09
select user_name, user_phone, user_email
from users
where user_phone like '09%';
-- danh sách đơn hàng sắp xếp theo ngày giảm dần
select order_id, user_id, order_date
from orders
order by order_date desc;
-- lấy 3 đơn hàng completed đầu tiên
select * from orders
where order_status = 'completed'
limit 3;
-- bỏ qua 2 bản ghi đầu tiên, lấy 3 bản ghi tiếp theo
select user_id, user_name
from users
limit 3 offset 2;

-- hiển thị đơn hàng completed kèm tên user
select o.order_id, u.user_name, o.order_date, o.total_price
from orders o
join users u on o.user_id = u.user_id
where o.order_status = 'completed';
-- liệt kê sản phẩm và order_id nếu có
select p.product_id, p.product_name, od.order_id
from products p
left join order_details od on p.product_id = od.product_id;
-- thống kê số đơn hàng theo trạng thái
select order_status, count(*) as total_order
from orders
group by order_status;
-- số lượng đơn hàng của mỗi user, chỉ lấy từ 2 đơn trở lên
select user_id, count(*) as count_order
from orders
group by user_id
having count_order >= 2;
-- đơn hàng có giá trị lớn hơn trung bình
select order_id, order_date, total_price
from orders
where total_price > (select avg(total_price) from orders);
