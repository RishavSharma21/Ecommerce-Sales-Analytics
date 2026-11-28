-- Create the table for the sample e-commerce sales CSV.
-- Run this script in MySQL Workbench before importing the CSV.

CREATE DATABASE IF NOT EXISTS ecommerce_analysis;
USE ecommerce_analysis;

CREATE TABLE IF NOT EXISTS ecommerce_sales (
    Order_ID VARCHAR(20) PRIMARY KEY,
    Order_Date DATE,
    Platform VARCHAR(30),
    Customer_ID VARCHAR(20),
    Product VARCHAR(50),
    Price DECIMAL(12,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Revenue DECIMAL(14,2),
    Country VARCHAR(50)
);

-- After creating the table, use MySQL Workbench's Table Data Import Wizard
-- to import data/ecommerce_sales.csv into ecommerce_sales.
