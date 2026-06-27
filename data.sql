INSERT INTO customers(name,email,city)
VALUES
('Rahul','rahul@gmail.com','Bangalore'),
('Priya','priya@gmail.com','Mumbai'),
('Arjun','arjun@gmail.com','Delhi');

INSERT INTO products(product_name,category,price,stock_quantity)
VALUES
('Laptop','Electronics',50000,20),
('Mouse','Electronics',500,100),
('Keyboard','Electronics',1500,50);

INSERT INTO orders(customer_id, order_date)
VALUES
(1,'2025-07-01'),
(2,'2025-07-02'),
(3,'2025-07-03'),
(1,'2025-07-05'),
(2,'2025-07-06'),
(3,'2025-07-07');

INSERT INTO order_items(order_id, product_id, quantity)
VALUES
(1,1,1),   -- Rahul bought 1 Laptop
(1,2,2),   -- Rahul bought 2 Mice

(2,3,1),   -- Priya bought 1 Keyboard

(3,2,3),   -- Arjun bought 3 Mice

(4,1,1),   -- Rahul bought 1 Laptop
(4,3,2),   -- Rahul bought 2 Keyboards

(5,2,1),   -- Priya bought 1 Mouse

(6,1,1),   -- Arjun bought 1 Laptop
(6,2,1),   -- Arjun bought 1 Mouse
(6,3,1);   -- Arjun bought 1 Keyboard


INSERT INTO payments(order_id, amount)
VALUES
(1,51000.00),
(2,1500.00),
(3,1500.00),
(4,53000.00),
(5,500.00),
(6,52000.00);


