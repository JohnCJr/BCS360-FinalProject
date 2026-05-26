# BCS360-FinalProject
Walmart Hypothetical Warehouse Database
SQL Server Final Project

Overview
This project is the final assignment for a SQL programming course, built using Microsoft SQL Server. It simulates a hypothetical warehouse database system for Walmart, designed around a real-world scenario: Walmart wants to pilot a new database system across 3 warehouse locations before any wider rollout.
The database was built to test core functionality — storing warehouse data, managing inventory and employees, tracking orders, and ensuring business rules are enforced at the database level.

Scenario
Walmart is evaluating a new database system for its warehouse operations. To test it safely, the pilot is limited to 3 warehouse locations with a small set of products. This database was designed to support that controlled test environment, simulating how data would flow in a real deployment.

Database Structure
Tables
TableDescriptionAddressStores location/address details for warehousesWarehouseWarehouse location records tied to the pilot programCategoryProduct category classificationsEmployeeEmployee records associated with warehouse locationsProductInventory items available across warehouse locations

Key Features
Triggers
Business rules enforced automatically at the database level:

Prevent new warehouse creation — since the pilot is limited to 3 locations, a trigger blocks any attempt to insert additional warehouse records

Functions
Custom functions created to support calculations:

Total Price Calculator — computes the total price for an order based on quantity and unit price
Inventory Percentage — calculates what percentage of total inventory a given product or category represents

Views
Pre-built views for common queries:

Employee and warehouse information lookup
Warehouse inventory overview
Top-selling items report

Stored Procedures
Reusable procedures for common database operations:

Update Order Status — changes the status of an order (e.g., pending → shipped → delivered)


Testing
A series of test queries and statements are included at the end of the script to verify that all components function correctly, including:

Trigger enforcement (e.g., attempting to add a 4th warehouse)
Function output validation
View result checks
Stored procedure execution


Technologies Used

Microsoft SQL Server
T-SQL (Transact-SQL)


How to Run

Open SQL Server Management Studio (SSMS)
Connect to your SQL Server instance
Open the .sql file
Execute the full script to create the database, tables, and all objects
Run the test section at the bottom to verify everything works as expected


Academic Context
This project was completed as a final project for a SQL programming course. It demonstrates practical application of:

Relational database design
T-SQL programming (triggers, functions, views, stored procedures)
Business rule enforcement at the database level
Database testing and validation
