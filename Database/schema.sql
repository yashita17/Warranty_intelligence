
CREATE DATABASE warranty_intelligence;

USE warranty_intelligence;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password_hash VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoices (
    invoice_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    invoice_number VARCHAR(100),
    seller VARCHAR(150),
    purchase_date DATE NOT NULL,
    total_amount DECIMAL(12,2),
    file_path VARCHAR(500),

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    invoice_id INT NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    brand VARCHAR(100),
    category VARCHAR(100),
    price DECIMAL(12,2),
    serial_number VARCHAR(150),

    FOREIGN KEY (invoice_id)
        REFERENCES invoices(invoice_id)
);

CREATE TABLE warranties (
    warranty_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    warranty_type VARCHAR(100),
    start_date DATE,
    end_date DATE,
    provider VARCHAR(150),
    terms_text TEXT,

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

CREATE TABLE notifications (
    notification_id INT AUTO_INCREMENT PRIMARY KEY,
    warranty_id INT NOT NULL,
    notification_date DATE NOT NULL,
    status VARCHAR(30) DEFAULT 'Pending',
    
    FOREIGN KEY (warranty_id)
        REFERENCES warranties(warranty_id)
);


USE warranty_intelligence;

-- USERS
INSERT INTO users (name, email, password_hash) VALUES
('Aarav Sharma', 'aarav@gmail.com', 'hash_001'),
('Priya Verma', 'priya@gmail.com', 'hash_002'),
('Rohan Mehta', 'rohan@gmail.com', 'hash_003'),
('Ananya Singh', 'ananya@gmail.com', 'hash_004'),
('Kabir Gupta', 'kabir@gmail.com', 'hash_005');

-- INVOICES
INSERT INTO invoices
(user_id, invoice_number, seller, purchase_date, total_amount, file_path)
VALUES
(1, 'INV1001', 'Amazon', '2025-01-15', 75000, 'data/raw/inv1001.pdf'),
(1, 'INV1002', 'Flipkart', '2025-03-10', 45000, 'data/raw/inv1002.pdf'),
(2, 'INV1003', 'Croma', '2025-02-20', 62000, 'data/raw/inv1003.pdf'),
(2, 'INV1004', 'Amazon', '2025-06-12', 18000, 'data/raw/inv1004.pdf'),
(3, 'INV1005', 'Reliance Digital', '2025-04-05', 85000, 'data/raw/inv1005.pdf'),
(3, 'INV1006', 'Amazon', '2025-07-18', 12000, 'data/raw/inv1006.pdf'),
(4, 'INV1007', 'Flipkart', '2025-08-22', 55000, 'data/raw/inv1007.pdf'),
(4, 'INV1008', 'Croma', '2025-09-14', 32000, 'data/raw/inv1008.pdf'),
(5, 'INV1009', 'Amazon', '2025-10-02', 28000, 'data/raw/inv1009.pdf'),
(5, 'INV1010', 'Reliance Digital', '2025-11-19', 95000, 'data/raw/inv1010.pdf');

-- PRODUCTS
INSERT INTO products
(invoice_id, product_name, brand, category, price, serial_number)
VALUES
(1, 'Galaxy Book 5', 'Samsung', 'Laptop', 75000, 'SAM001'),
(2, 'iPhone 15', 'Apple', 'Smartphone', 45000, 'APP001'),
(3, '55-inch Smart TV', 'Sony', 'Television', 62000, 'SON001'),
(4, 'Air Conditioner', 'LG', 'Home Appliance', 18000, 'LG001'),
(5, 'Gaming Laptop', 'Lenovo', 'Laptop', 85000, 'LEN001'),
(6, 'Wireless Headphones', 'Sony', 'Accessories', 12000, 'SON002'),
(7, 'Refrigerator', 'Samsung', 'Home Appliance', 55000, 'SAM002'),
(8, 'Washing Machine', 'LG', 'Home Appliance', 32000, 'LG002'),
(9, 'Tablet', 'Apple', 'Tablet', 28000, 'APP002'),
(10, 'Premium Smartphone', 'Samsung', 'Smartphone', 95000, 'SAM003'),
(1, 'Wireless Mouse', 'Logitech', 'Accessories', 1500, 'LOG001'),
(3, 'Soundbar', 'Sony', 'Accessories', 8000, 'SON003'),
(5, 'Laptop Backpack', 'Lenovo', 'Accessories', 2000, 'LEN002'),
(7, 'Microwave Oven', 'LG', 'Home Appliance', 12000, 'LG003'),
(10, 'Smart Watch', 'Samsung', 'Wearable', 15000, 'SAM004');

-- WARRANTIES
INSERT INTO warranties
(product_id, warranty_type, start_date, end_date, provider, terms_text)
VALUES
(1, 'Manufacturer', '2025-01-15', '2026-01-15', 'Samsung', '1 year standard warranty'),
(2, 'Manufacturer', '2025-03-10', '2026-03-10', 'Apple', '1 year limited warranty'),
(3, 'Manufacturer', '2025-02-20', '2027-02-20', 'Sony', '2 years comprehensive warranty'),
(4, 'Extended', '2025-06-12', '2028-06-12', 'LG', '3 years extended coverage'),
(5, 'Manufacturer', '2025-04-05', '2027-04-05', 'Lenovo', '2 years onsite warranty'),
(6, 'Manufacturer', '2025-07-18', '2026-07-18', 'Sony', '1 year warranty'),
(7, 'Manufacturer', '2025-08-22', '2027-08-22', 'Samsung', '2 years warranty'),
(8, 'Manufacturer', '2025-09-14', '2026-09-14', 'LG', '1 year warranty'),
(9, 'Manufacturer', '2025-10-02', '2026-10-02', 'Apple', '1 year limited warranty'),
(10, 'Extended', '2025-11-19', '2028-11-19', 'Samsung', '3 years extended warranty'),
(11, 'Manufacturer', '2025-01-15', '2026-01-15', 'Logitech', '1 year warranty'),
(12, 'Manufacturer', '2025-02-20', '2026-02-20', 'Sony', '1 year warranty'),
(13, 'Manufacturer', '2025-04-05', '2026-04-05', 'Lenovo', '1 year warranty'),
(14, 'Manufacturer', '2025-08-22', '2026-08-22', 'LG', '1 year warranty'),
(15, 'Manufacturer', '2025-11-19', '2026-11-19', 'Samsung', '1 year warranty');

-- NOTIFICATIONS
INSERT INTO notifications
(warranty_id, notification_date, status)
VALUES
(1, '2025-12-15', 'Sent'),
(2, '2026-02-10', 'Pending'),
(3, '2026-02-20', 'Pending'),
(4, '2028-05-12', 'Pending'),
(5, '2027-03-05', 'Pending'),
(6, '2026-06-18', 'Pending'),
(7, '2027-08-01', 'Pending'),
(8, '2026-09-01', 'Pending'),
(9, '2026-09-02', 'Pending'),
(10, '2028-11-01', 'Pending'),
(11, '2025-12-15', 'Sent'),
(12, '2026-02-10', 'Pending'),
(13, '2026-04-01', 'Pending'),
(14, '2026-08-01', 'Pending'),
(15, '2026-11-01', 'Pending');

