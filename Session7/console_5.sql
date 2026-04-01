create schema ex4;

create table ex4.customer(
    customer_id serial primary key ,
    full_name varchar(100),
    region varchar (50)
);
create table ex4.oder(
    oder_id serial primary key ,
    customer_id int references ex4.customer(customer_id),
    total_amount decimal(10,2),
    oder_date date,
    status varchar(20)
);
create table ex4.product(
    product_id serial primary key ,
    name varchar(100),
    price decimal(10,2),
    category varchar(50)
);
create table ex4.order_detail(
    oder_id int references ex4.oder(oder_id),
    product_id int references ex4.product(product_id),
    quantity int
);
INSERT INTO ex4.customer (full_name, region)
VALUES
    ('Nguyen Van A', 'North'),
    ('Tran Thi B', 'South'),
    ('Le Van C', 'Central'),
    ('Pham Thi D', 'North'),
    ('Hoang Van E', 'South'),
    ('Do Thi F', 'Central'),
    ('Bui Van G', 'North'),
    ('Nguyen Thi H', 'South');

INSERT INTO ex4.product (name, price, category)
VALUES
    ('Laptop Dell', 20000000, 'Electronics'),
    ('iPhone 13', 25000000, 'Electronics'),
    ('Chuột Logitech', 300000, 'Accessory'),
    ('Bàn phím cơ', 1500000, 'Accessory'),
    ('Tai nghe Sony', 2000000, 'Audio'),
    ('Màn hình LG', 5000000, 'Electronics');

INSERT INTO ex4.oder (customer_id, total_amount, oder_date, status)
VALUES
    (1, 20300000, '2024-01-10', 'completed'),
    (2, 25000000, '2024-01-12', 'completed'),
    (3, 3500000, '2024-01-15', 'pending'),
    (4, 5000000, '2024-01-18', 'completed'),
    (5, 27000000, '2024-01-20', 'completed'),
    (6, 2000000, '2024-01-22', 'cancelled'),
    (7, 21500000, '2024-01-25', 'completed'),
    (8, 5300000, '2024-01-28', 'completed');
INSERT INTO ex4.order_detail (oder_id, product_id, quantity)
VALUES
    (1, 1, 1),
    (1, 3, 1),

    (2, 2, 1),

    (3, 4, 2),

    (4, 6, 1),

    (5, 2, 1),
    (5, 3, 2),

    (6, 5, 1),

    (7, 1, 1),
    (7, 4, 1),

    (8, 6, 1),
    (8, 3, 1);

create view v_revenue_by_region as
select c.region ,
       sum(o.total_amount) as total_revenue
from ex4.customer c
join ex4.oder o on c.customer_id = o.customer_id
group by c.region;
--1
select region,
       total_revenue
from v_revenue_by_region
order by total_revenue desc
limit 3;
--2
create view v_revenue_above_avg as
select
from v_revenue_by_region
where total_revenue >
      (
          select avg(total_revenue)
          from v_revenue_by_region
          );

select *
from v_revenue_above_avg;