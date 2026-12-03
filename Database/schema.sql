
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
