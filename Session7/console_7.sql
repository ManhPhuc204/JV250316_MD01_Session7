create schema ex2;

create table ex2.customer(
    customer_id serial primary key ,
    full_name varchar(100),
    email varchar(100),
    phone varchar(15)
);

create table ex2.orders(
    order_id serial primary key ,
    customer_id int references ex2.customer(customer_id),
    total_amount decimal(10,2),
    order_date date
);
INSERT INTO ex2.customer (full_name, email, phone)
VALUES
    ('Nguyen Van A', 'a@gmail.com', '0901234567'),
    ('Tran Thi B', 'b@gmail.com', '0902345678'),
    ('Le Van C', 'c@gmail.com', '0903456789'),
    ('Pham Thi D', 'd@gmail.com', '0904567890'),
    ('Hoang Van E', 'e@gmail.com', '0905678901'),
    ('Do Thi F', 'f@gmail.com', '0906789012'),
    ('Bui Van G', 'g@gmail.com', '0907890123'),
    ('Nguyen Thi H', 'h@gmail.com', '0908901234');
INSERT INTO ex2.orders (customer_id, total_amount, order_date)
VALUES
    (1, 1000000, '2024-01-10'),
    (2, 2500000, '2024-01-12'),
    (3, 1500000, '2024-01-15'),
    (1, 3000000, '2024-01-18'),
    (4, 500000, '2024-01-20'),
    (5, 7000000, '2024-01-22'),
    (6, 1200000, '2024-01-25'),
    (2, 2200000, '2024-01-28'),
    (7, 4500000, '2024-02-01'),
    (8, 800000, '2024-02-03'),
    (3, 2700000, '2024-02-05'),
    (5, 3300000, '2024-02-07');
--1
--a
create view v_order_summary as
select full_name,
       total_amount,
       order_date
from ex2.orders o
join ex2.customer c on c.customer_id = o.customer_id;

--2
select *
from v_order_summary;
--3
create view v_oder_infor as
select *
from ex2.orders o
where o.total_amount >= 1000000;

select *
from v_oder_infor;

update v_oder_infor set total_amount = 2000000
where order_id = 1;
--4
create view v_monthly_sales  as
select date_trunc('month',order_date) as month,
       sum(total_amount) as total_revenue
from ex2.orders
group by date_trunc('month', order_date)
order by month;

select *
from v_monthly_sales;
--5
drop view v_monthly_sales;
create materialized view  v_monthly_sales  as
select date_trunc('month',order_date) as month,
       sum(total_amount) as total_revenue
from ex2.orders
group by date_trunc('month', order_date)
order by month;

drop materialized view v_monthly_sales;
--View dùng để truy vấn nó không lưu dữ liệu, vì vậy khi DROP VIEW sẽ nhanh hơn
--MATERIALIZED VIEW lưu dữ liệu thực nên truy vấn nhanh hơn.Khi DROP MATERIALIZED VIEW cần xóa cả câu truy vấn lẫn dữ liệu nên lâu hơn


