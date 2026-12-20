DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    segment VARCHAR(30),
    signup_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    unit_price DECIMAL(10, 2)
);


CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1, 'Aarav Mehta', 'Mumbai', 'Consumer', '2025-01-10'),
(2, 'Priya Sharma', 'Bengaluru', 'Corporate', '2025-01-18'),
(3, 'Rohan Nair', 'Delhi', 'Consumer', '2025-02-02'),
(4, 'Sneha Iyer', 'Mumbai', 'Small Business', '2025-02-14'),
(5, 'Vikram Singh', 'Pune', 'Corporate', '2025-03-01'),
(6, 'Ananya Rao', 'Bengaluru', 'Consumer', '2025-03-11'),
(7, 'Kabir Verma', 'Hyderabad', 'Small Business', '2025-03-25'),
(8, 'Neha Kapoor', 'Delhi', 'Consumer', '2025-04-05');

INSERT INTO products VALUES
(101, 'Laptop Pro 14', 'Electronics', 1200.00),
(102, 'Wireless Mouse', 'Accessories', 25.00),
(103, 'Mechanical Keyboard', 'Accessories', 85.00),
(104, '27-inch Monitor', 'Electronics', 320.00),
(105, 'Ergonomic Chair', 'Furniture', 250.00),
(106, 'Standing Desk', 'Furniture', 480.00),
(107, 'USB-C Hub', 'Accessories', 45.00);

INSERT INTO orders VALUES
(1001, 1, 101, 1, '2025-04-10'),
(1002, 2, 104, 2, '2025-04-12'),
(1003, 3, 102, 3, '2025-04-15'),
(1004, 4, 105, 4, '2025-04-18'),
(1005, 5, 101, 2, '2025-04-20'),
(1006, 2, 103, 2, '2025-04-22'),
(1007, 6, 107, 2, '2025-04-25'),
(1008, 1, 102, 2, '2025-05-01'),
(1009, 7, 106, 2, '2025-05-03'),
(1010, 4, 104, 1, '2025-05-07'),
(1011, 5, 106, 1, '2025-05-10'),
(1012, 8, 103, 1, '2025-05-14'),
(1013, 2, 101, 1, '2025-05-18'),
(1014, 3, 107, 3, '2025-05-20'),
(1015, 6, 105, 1, '2025-05-25');