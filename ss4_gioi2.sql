CREATE TABLE ss4_gioi2.customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE ss4_gioi2.orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES ss4_gioi2.customers(id),
    product VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2),
    order_date DATE
);

INSERT INTO ss4_gioi2.customers (name, city) VALUES
    ('An', 'Ha Noi'),
    ('Binh', 'HCM'),
    ('Cuong', 'Da Nang'),
    ('Dương', 'Ha Noi');

INSERT INTO ss4_gioi2.orders (customer_id, product, quantity, price, order_date) VALUES
    (1, 'Laptop', 2, 1500.00, '2025-10-01'),
    (2, 'Chuot', 5, 25.25, '2025-10-02'),
    (3,'Ban phim', 3, 120.00, '2025-10-03'),
    (1, 'Laptop', 1, 1500.00, '2025-10-05'),
    (4, 'Tu lanh', 1, 800.00, '2025-10-06');


--1
INSERT INTO ss4_gioi2.orders (customer_id, product, quantity, price, order_date)
VALUES (2, 'Laptop', 1, 1500.00, '2025-10-10');
--2
UPDATE ss4_gioi2.orders
SET quantity = 3
WHERE orders.customer_id = (
    SELECT id FROM ss4_gioi2.customers WHERE name = 'An'
)
    AND orders.product = 'Laptop' AND orders.order_date = '2025-10-01';
--3
DELETE FROM ss4_gioi2.orders WHERE orders.quantity = 0;
--4
SELECT
    c.name,
    o.product,
    (o.price * o.quantity) AS total_amount
FROM ss4_gioi2.orders o
INNER JOIN ss4_gioi2.customers c on c.id = o.customer_id
ORDER BY total_amount DESC ;
--5
SELECT
    c.name,
    o.product,
    o.quantity,
    COUNT(o.quantity) AS order_count
FROM ss4_gioi2.customers c
INNER JOIN ss4_gioi2.orders o on c.id = o.customer_id
GROUP BY c.name, o.product, o.quantity
HAVING COUNT(o.quantity) > 2000;
--6
SELECT
    c.id,
    c.name,
    c.city
FROM ss4_gioi2.customers c
INNER JOIN ss4_gioi2.orders o on c.id = o.customer_id
WHERE c.city like 'Ha Noi' AND o.product like 'Laptop';
--7
SELECT
    c.id,
    c.name,
    (o.quantity * o.price) AS order_total
FROM ss4_gioi2.customers c
INNER JOIN ss4_gioi2.orders o on c.id = o.customer_id
ORDER BY order_total DESC
LIMIT 3
OFFSET 0;