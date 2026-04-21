create database antifraud;
use antifraud;

create table users (
    user_id int auto_increment primary key,
    user_name varchar(100) not null
);

create table booking (
    booking_id int auto_increment primary key,
    user_id int not null,
    hotel_id int not null,
    status varchar(50) not null,
    foreign key (user_id) references users(user_id)
);

insert into users (user_name) values
('Nguyễn Văn A'),
('Trần Thị B'),
('Lê Văn C'),
('Phạm Thị D'),
('Hoàng Văn E');

insert into booking (user_id, hotel_id, status) values
(1, 1, 'COMPLETED'),
(1, 2, 'CANCELLED'),
(1, 3, 'CANCELLED'),
(1, 4, 'CANCELLED'),
(1, 5, 'CANCELLED'),
(1, 6, 'CANCELLED'),
(1, 7, 'COMPLETED'),
(1, 8, 'COMPLETED'),
(1, 9, 'COMPLETED'),
(1, 10, 'COMPLETED'),

(2, 1, 'COMPLETED'),
(2, 2, 'COMPLETED'),
(2, 3, 'COMPLETED'),
(2, 4, 'CANCELLED'),
(2, 5, 'COMPLETED');

select 
    b.user_id,
    count(*) as total_bookings,
    sum(case when b.status = 'cancelled' then 1 else 0 end) as cancelled_bookings
from booking b
group by b.user_id
having count(*) >= 10
   and sum(case when b.status = 'cancelled' then 1 else 0 end) > 5;
