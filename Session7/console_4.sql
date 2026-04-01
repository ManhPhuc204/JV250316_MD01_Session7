CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50)
                       );

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    category TEXT[],
    price NUMERIC(10,2)
                      );

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    product_id INT REFERENCES products(product_id),
    order_date DATE,
    quantity INT
                    );
INSERT INTO customers (full_name, email, city)
VALUES
    ('Nguyễn Văn A', 'a@gmail.com', 'Hà Nội'),
    ('Trần Thị B', 'b@gmail.com', 'Đà Nẵng'),
    ('Lê Văn C', 'c@gmail.com', 'TP.HCM'),
    ('Phạm Thị D', 'd@gmail.com', 'Hải Phòng'),
    ('Hoàng Văn E', 'e@gmail.com', 'Cần Thơ');
INSERT INTO products (product_name, category, price)
VALUES
    ('Laptop Dell', ARRAY['Electronics', 'Computer'], 1100),
    ('iPhone 15', ARRAY['Electronics', 'Mobile'], 1200),
    ('Bàn học gỗ', ARRAY['Furniture'], 300),
    ('Ghế xoay', ARRAY['Furniture', 'Office'], 200),
    ('Tai nghe Sony', ARRAY['Electronics', 'Audio'], 150);
INSERT INTO orders (customer_id, product_id, order_date, quantity)
VALUES
    (1, 1, '2025-03-01', 1),
    (1, 2, '2025-03-02', 2),
    (2, 3, '2025-03-03', 1),
    (3, 4, '2025-03-04', 3),
    (4, 5, '2025-03-05', 2),
    (5, 1, '2025-03-06', 1),
    (2, 2, '2025-03-07', 1),
    (3, 3, '2025-03-08', 2),
    (4, 4, '2025-03-09', 1),
    (5, 5, '2025-03-10', 3);

--1
create index idx_email on customers(email);
create index idx_city on customers using hash (city);
create index idx_gin_category on products using gin (category);
create index idx_gist_price on products (price);

--2
--a
explain select *
from customers
where email = 'a@gmail.com';
--b
explain select *
from products
where 'Electronics' = any (category);
--c
explain select *
from products
where price between 500 and 1000;
--d
--4
create index idx_oder_date on orders(order_date);
cluster orders using idx_oder_date;

select order_date
from orders;
--5
create view vw_oders as
select c.customer_id,
       c.full_name,
       p.product_id,
       p.product_name,
       p.price,
       o.quantity,
       (o.quantity * p.price) as total_revenue
from orders o
join customers c on o.customer_id = c.customer_id
join products p on o.product_id = p.product_id;
--a
select full_name,
       sum(quantity) as "Tổng số lượng"
from vw_oders
group by full_name
order by "Tổng số lượng" desc
limit 3;
--b
select product_name,
       sum(total_revenue) as "Tổng doang thu"
from vw_oders
group by product_name;
--6
create view v_customer_city as
select customer_id, full_name,city
from customers
with check option ;

select *
from customers
where customer_id = 1;

update v_customer_city set city = 'Hồ Chí Minh'
where customer_id = 1;


