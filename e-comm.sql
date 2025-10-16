CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(50) NOT NULL,
  address VARCHAR(255)
);

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  description TEXT,
  price DECIMAL(10,2) CHECK(price >= 0),
  stockQuantity INT CHECK(stockQuantity >= 0)
);

CREATE TABLE cart (
  cart_id INT PRIMARY KEY,
  customer_id INT,
  product_id INT,
  quantity INT CHECK(quantity > 0),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  total_price DECIMAL(10,2),
  shipping_address VARCHAR(255),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
  order_item_id INT PRIMARY KEY,
  order_id INT,
  product_id INT,
  quantity INT,
  itemAmount DECIMAL(10,2),
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);


INSERT INTO customers VALUES
(1,'Alice','alice@gmail.com','pass123','Delhi'),
(2,'Bob','bob@gmail.com','pass234','Mumbai'),
(3,'Carol','carol@gmail.com','pass345','Chennai'),
(4,'David','david@gmail.com','pass456','Kolkata'),
(5,'Eve','eve@gmail.com','pass567','Bangalore');

INSERT INTO products VALUES
(1,'Refrigerator','Double door',1200,10),
(2,'TV','LED 42 inch',900,5),
(3,'Laptop','Dell Inspiron',800,8),
(4,'Phone','Samsung S21',700,15),
(5,'Mixer','Kitchen appliance',90,20);

INSERT INTO orders VALUES
(1, 1, '2023-03-10', 1800, 'Delhi'),
(2, 2, '2023-04-15', 900, 'Mumbai'),
(3, 3, '2023-05-20', 1500, 'Chennai'),
(4, 4, '2024-01-12', 2200, 'Kolkata'),
(5, 5, '2024-02-05', 700, 'Bangalore'),
(6, 1, '2024-05-10', 1200, 'Delhi'),
(7, 3, '2024-07-21', 850, 'Chennai'),
(8, 2, '2024-08-05', 600, 'Mumbai'),
(9, 4, '2024-09-10', 1100, 'Kolkata'),
(10, 5, '2024-10-01', 950, 'Bangalore');

INSERT INTO cart VALUES
(1, 1, 1, 1),
(2, 1, 4, 2),
(3, 2, 2, 1),
(4, 2, 3, 1),
(5, 3, 5, 3),
(6, 3, 4, 1),
(7, 4, 1, 2),
(8, 4, 2, 1),
(9, 5, 3, 1),
(10, 5, 5, 2);

INSERT INTO order_items VALUES
(1, 1, 1, 1, 1200),
(2, 1, 4, 1, 600),
(3, 2, 2, 1, 900),
(4, 3, 3, 1, 800),
(5, 3, 5, 5, 450),
(6, 4, 1, 1, 1200),
(7, 4, 3, 1, 800),
(8, 4, 4, 1, 700),
(9, 5, 4, 1, 700),
(10, 6, 1, 1, 1200);


UPDATE products SET price = 800 WHERE name = 'Refrigerator';


DELETE FROM cart WHERE customer_id = 3;


SELECT * FROM products WHERE price < 100;


SELECT * FROM products WHERE stockQuantity > 5;


SELECT * FROM orders WHERE total_price BETWEEN 500 AND 1000;
SELECT * FROM products WHERE name LIKE '%r';


SELECT * FROM cart WHERE customer_id = 5;


SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE YEAR(o.order_date) = 2023;


SELECT name, MIN(stockQuantity) FROM products GROUP BY name;


SELECT c.name, SUM(o.total_price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;


SELECT c.name, AVG(o.total_price) AS avg_order
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;


SELECT c.name, COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;


SELECT c.name, MAX(o.total_price) AS max_order
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;


SELECT c.name, SUM(o.total_price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
HAVING SUM(o.total_price) > 1000;


