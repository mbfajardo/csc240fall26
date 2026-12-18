CREATE DATABASE beauty_store;

-- Select the beauty_store database
USE beauty_store;

-- Create the Product table
CREATE TABLE Product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    brand VARCHAR(50),
    category VARCHAR(50),
    description TEXT,
    price DECIMAL(10,2) NOT NULL
);

-- Create the Inventory table
CREATE TABLE Inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    quantity_available INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 5,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

-- Create the Brand table
CREATE TABLE Brand (
    brand_id INT AUTO_INCREMENT PRIMARY KEY,
    brand_name VARCHAR(100) NOT NULL,
    brand_description TEXT
);

-- Create the Customer table
CREATE TABLE Customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20)
);

-- Create the Employee table
CREATE TABLE Employee (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    job_title VARCHAR(50)
);

-- Create the Message table
CREATE TABLE Message (
    message_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    employee_id INT,
    message_subject VARCHAR(150),
    customer_question TEXT NOT NULL,
    employee_response TEXT,
    message_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id)
);

-- Create the FAQ table
CREATE TABLE FAQ (
    faq_id INT AUTO_INCREMENT PRIMARY KEY,
    category VARCHAR(50) NOT NULL,
    question VARCHAR(255) NOT NULL,
    answer TEXT NOT NULL
);

-- Insert sample products into the Product table
INSERT INTO Product (product_name, brand, category, description, price)
VALUES
('Hydrating Face Serum', 'The Ordinary', 'Skincare',
 'Lightweight serum for skin hydration', 12.50),
('Vitamin C Cleanser', 'CeraVe', 'Skincare',
 'Daily facial cleanser with vitamin C', 14.99),
('Rose Eau de Parfum', 'Chanel', 'Fragrance',
 'Floral fragrance with rose notes', 95.00),
('Vanilla Body Mist', 'Sol de Janeiro', 'Body Care',
 'Sweet vanilla-scented body mist', 25.00);

-- Insert sample inventory quantities
INSERT INTO Inventory (product_id, quantity_available, reorder_level)
VALUES
(1, 25, 5),
(2, 18, 5),
(3, 10, 3),
(4, 30, 5);

 -- Display all products
SELECT * FROM Product;

-- Display all inventory records
SELECT * FROM Inventory;

-- Insert sample brands
INSERT INTO Brand (brand_name, brand_description)
VALUES
('The Ordinary', 'Skincare products'),
('CeraVe', 'Skincare and facial care products'),
('Chanel', 'Luxury beauty and fragrance products'),
('Sol de Janeiro', 'Body care and fragrance products');

-- Insert sample customers
INSERT INTO Customer (first_name, last_name, email, phone)
VALUES
('Rebecca', 'Sanchez', 'sanchreb@example.com', '555-0101'),
('Patricia', 'Ruiz', 'ruizpat@example.com', '555-0102'),
('Sara', 'Flores', 'florsara@example.com', '555-0103');

-- Insert sample employees
INSERT INTO Employee (first_name, last_name, email, job_title)
VALUES
('Margaret', 'Wilson', 'wilsonm@beautystore.com', 'Sales Associate'),
('Mia', 'Lopez', 'lopezm@beautystore.com', 'Customer Service');

-- Insert sample customer messages and employee responses
INSERT INTO Message
(customer_id, employee_id, message_subject, customer_question, employee_response)
VALUES
(1, 1, 'Product for dry skin',
 'Is the Hydrating Face Serum suitable for dry skin?',
 'The serum is designed to help with skin hydration.'),
(2, 2, 'Fragrance question',
 'How should I store my perfume?',
 'Store perfume in a cool place away from direct sunlight.'),
(3, 1, 'Product availability',
 'Do you have the Vanilla Body Mist in stock?',
 'Yes, the Vanilla Body Mist is currently available.');

-- Insert frequently asked questions
INSERT INTO FAQ (category, question, answer)
VALUES
('Skincare',
 'How should I store skincare products?',
 'Store products according to their labels and keep them away from excessive heat.'),
('Fragrance',
 'How should I store perfume?',
 'Keep perfume in a cool, dry place away from direct sunlight.'),
('Product Availability',
 'How can I check if a product is in stock?',
 'Employees can check the Inventory table for the available quantity.');


-- Display all brands
SELECT * FROM Brand;

-- Display all customers
SELECT * FROM Customer;

-- Display all employees
SELECT * FROM Employee;

-- Display all customer messages
SELECT * FROM Message;

-- Display all FAQ
SELECT * FROM FAQ;

-- Alter the Message table to add an inquiry status column
USE beauty_store;

ALTER TABLE Message
ADD message_status VARCHAR(20) DEFAULT 'Pending';

-- Update the status of customer inquiries
UPDATE Message
SET message_status = 'Answered'
WHERE message_id = 1;

UPDATE Message
SET message_status = 'Resolved'
WHERE message_id = 2;

-- Display customer messages and their inquiry statuses
SELECT * FROM Message;

-- =========================================
-- DATABASE IMPROVEMENTS BASED ON PROJECT FEEDBACK
-- =========================================

USE beauty_store;

-- Alter the Customer and Employee table
ALTER TABLE Customer
ADD CONSTRAINT unique_customer_email UNIQUE (email);

ALTER TABLE Employee
ADD CONSTRAINT unique_employee_email UNIQUE (email);

-- Add care instructions to the Product table
ALTER TABLE Product
ADD care_instructions TEXT;

-- Update product care instructions
UPDATE Product
SET care_instructions = 'Store in a cool, dry place away from direct sunlight.'
WHERE product_id = 3;

UPDATE Product
SET care_instructions = 'Follow the product label instructions and avoid excessive heat.'
WHERE product_id = 1;

UPDATE Product
SET care_instructions = 'Store according to the product label.'
WHERE product_id = 2;

UPDATE Product
SET care_instructions = 'Keep away from excessive heat and direct sunlight.'
WHERE product_id = 4;

-- Create a view to display skincare products
CREATE VIEW skincare_products AS
SELECT
    product_id,
    product_name,
    brand,
    category,
    description,
    care_instructions,
    price
FROM Product
WHERE category = 'Skincare';

-- Display skincare products
SELECT * FROM skincare_products;

-- Create a view to display fragrance products
CREATE VIEW fragrance_products AS
SELECT
    product_id,
    product_name,
    brand,
    category,
    description,
    care_instructions,
    price
FROM Product
WHERE category = 'Fragrance';

-- Display fragrance products
SELECT * FROM fragrance_products;

-- Create a stored procedure to add a customer message
DELIMITER //

CREATE PROCEDURE create_message(
    IN p_customer_id INT,
    IN p_message_subject VARCHAR(150),
    IN p_customer_question TEXT
)
BEGIN
    INSERT INTO Message (
        customer_id,
        message_subject,
        customer_question,
        message_status
    )
    VALUES (
        p_customer_id,
        p_message_subject,
        p_customer_question,
        'Pending'
    );
END //

DELIMITER ;

-- Create a stored procedure to respond to a customer message
DELIMITER //

CREATE PROCEDURE respond_to_message(
    IN p_message_id INT,
    IN p_employee_id INT,
    IN p_employee_response TEXT
)
BEGIN
    UPDATE Message
    SET
        employee_id = p_employee_id,
        employee_response = p_employee_response,
        message_status = 'Answered'
    WHERE message_id = p_message_id;
END //

DELIMITER ;

-- Create a function to calculate total inventory value
DELIMITER //

CREATE FUNCTION calculate_inventory_value()
RETURNS DECIMAL(12,2)
READS SQL DATA
BEGIN
    DECLARE total_value DECIMAL(12,2);

    SELECT SUM(Product.price * Inventory.quantity_available)
    INTO total_value
    FROM Product
    INNER JOIN Inventory ON Product.product_id = Inventory.product_id;

    RETURN IFNULL(total_value, 0);
END //

DELIMITER ;

-- Calculate the total value of available store inventory
SELECT calculate_inventory_value() AS total_inventory_value;

-- Test the create_message stored procedure
CALL create_message(
    1,
    'Skincare question',
    'Can I use the Hydrating Face Serum every day?'
);

-- Display the newly created message
SELECT * FROM Message
ORDER BY message_id DESC;

-- Test the respond_to_message stored procedure
CALL respond_to_message(
    4,
    1,
    'Please follow the product label instructions.'
);

-- Display the updated message
SELECT * FROM Message
WHERE message_id = 4;
