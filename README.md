# CSC240 Class Project

## Project Title
Beauty Store Inventory and Customer Inquiry System

## Overview
For my CSC240 class project, I decided to create a database for a beauty and fragrance store. The database will help organize product information, manage inventory, and store customer inquiries and frequently asked questions.

## Project Description
This project is a database system for a beauty and fragrance store. It is designed to help manage product information, inventory, customer inquiries, and frequently asked questions.

## Project Goals
- Organize beauty and fragrance product information.
- Track inventory quantities and reorder levels.
- Store customer information and inquiries.
- Help employees respond to common customer questions using FAQs.

## Database Tables
The database currently includes seven tables:

- Product: Stores product names, brands, categories, descriptions, prices, and care instructions.
- Inventory: Tracks available quantities and reorder levels.
- Brand: Stores brand information.
- Customer: Stores customer contact information.
- Employee: Stores employee information.
- Message: Stores customer questions and employee responses.
- FAQ: Stores frequently asked questions and answers about beauty products.
  
## Database Objects
### Views
Two views were created to organize product information:
- skincare_products: Displays products categorized as skincare.
- fragrance_products: Displays products categorized as fragrance.
  
### Stored Procedures
Two stored procedures were created to manage customer inquiries:
- create_message: Adds a new customer message and automatically assigns it to a Pending status.
- respond_to_message: Updates a customer message with an employee response and changes its status to Answered.
  
### Function
- calculate_inventory_value: Calculates the total value of available store inventory by multiplying product prices by their available quantities.

## Current Progress
- Created the beauty_store database.
- Created all seven tables.
- Added sample data to each table.
- Added SQL queries to display the records in the tables.
- Added unique constraints to Customer and Employee email columns.
- Added product care instructions to the Product table.
- Added a message status column to track Pending, Answered, and Resolved inquiries.
- Created skincare and fragrance product views.
- Created stored procedures to add and respond to customer messages.
- Created a function to calculate the total value of inventory.
- Added SQL statements to test and execute the database objects.

## Future Plans
- Create a view that displays product information and inventory quantities together.
- Create a stored procedure to check product availability.
- Consider using a trigger to track inventory changes.

## Files
- beauty_store.sql: Contains the database schema, sample data, database improvements, views, stored procedures, function, and execution statements.
