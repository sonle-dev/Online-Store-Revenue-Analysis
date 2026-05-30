CREATE DATABASE OnlineStoreDB;
CREATE SCHEMA store;

CREATE TABLE store.customers
(
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE store.orders
(
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount NUMERIC(10,2) NOT NULL,
    CONSTRAINT fk_orders_customers FOREIGN KEY(customer_id) references store.customers(customer_id)
);

CREATE TABLE store.order_items
(
    item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    CONSTRAINT fk_order_items_orders FOREIGN KEY(order_id) references store.orders(order_id)
);

INSERT INTO store.customers
(
    customer_name,
    city
)
VALUES
    ('Nguyễn Văn A', 'Hà Nội'),
    ('Trần Thị B', 'Đà Nẵng'),
    ('Lê Văn C', 'Hồ Chí Minh'),
    ('Phạm Thị D', 'Hà Nội');

INSERT INTO store.orders
(
    customer_id,
    order_date,
    total_amount
)
VALUES
    (1, '2025-01-10', 12000),
    (2, '2025-01-15', 8500),
    (1, '2025-02-01', 15000),
    (3, '2025-02-10', 20000),
    (4, '2025-03-05', 7000);

INSERT INTO store.order_items
(
    order_id,
    product_name,
    quantity,
    price
)
VALUES
    (1, 'Laptop Dell', 1, 12000),
    (2, 'Tai nghe Bluetooth', 2, 4250),
    (3, 'IPhone 15', 1, 15000),
    (4, 'Màn hình LG', 2, 10000),
    (5, 'Bàn phím cơ', 1, 7000);

SELECT
    customer_id,
    customer_name,
    city
FROM store.customers;

SELECT
    order_id,
    customer_id,
    order_date,
    total_amount
FROM store.orders;

SELECT
    item_id,
    order_id,
    product_name,
    quantity,
    price
FROM store.order_items;

SELECT
    c.customer_name AS customer_name,
    o.order_date AS order_date,
    o.total_amount AS total_amount
FROM store.customers AS c
         INNER JOIN store.orders AS o ON c.customer_id = o.customer_id
ORDER BY
    o.order_date ASC;

SELECT
    SUM(o.total_amount) AS total_revenue,
    AVG(o.total_amount) AS average_order_value,
    MAX(o.total_amount) AS max_order_amount,
    MIN(o.total_amount) AS min_order_amount,
    COUNT(o.order_id) AS order_count
FROM store.orders AS o;

SELECT
    c.city AS city,
    SUM(o.total_amount) AS total_revenue
FROM store.customers AS c
         INNER JOIN store.orders AS o  ON c.customer_id = o.customer_id
GROUP BY
    c.city
HAVING
    SUM(o.total_amount) > 10000
ORDER BY
    total_revenue DESC;

SELECT
    c.customer_name AS customer_name,
    o.order_date AS order_date,
    oi.product_name AS product_name,
    oi.quantity AS quantity,
    oi.price AS price
FROM store.customers AS c
         INNER JOIN store.orders AS o  ON c.customer_id = o.customer_id
         INNER JOIN store.order_items AS oi ON o.order_id = oi.order_id
ORDER BY
    o.order_date ASC;

SELECT
    c.customer_name AS customer_name,
    SUM(o.total_amount) AS total_revenue
FROM store.customers AS c
         INNER JOIN store.orders AS o ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
HAVING
    SUM(o.total_amount) =
    (
        SELECT
            MAX(customer_revenue)
        FROM
            (
                SELECT
                    customer_id,
                    SUM(total_amount) AS customer_revenue
                FROM store.orders
                GROUP BY
                    customer_id
            ) AS revenue_table
    );