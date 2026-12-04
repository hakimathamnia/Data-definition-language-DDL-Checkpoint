-- =====================================================
--  Data Definition Language (DDL) Checkpoint
--  Author: Hakim Athamnia
--  SQL dialect: Oracle (VARCHAR2, NUMBER, SYSDATE)
-- =====================================================

-- -----------------------------------------------------
-- 1. Creation of the tables
--    Customer and Product are created first, because
--    Orders references them with foreign keys.
-- -----------------------------------------------------

-- Customer (Customer_id, Customer_Name, Customer_Tel)
CREATE TABLE Customer (
    Customer_id    VARCHAR2(20),
    Customer_Name  VARCHAR2(20) NOT NULL,
    Customer_Tel   NUMBER,
    CONSTRAINT pk_customer PRIMARY KEY (Customer_id)
);

-- Product (Product_id, Product_Name, Price)
CREATE TABLE Product (
    Product_id     VARCHAR2(20),
    Product_Name   VARCHAR2(20) NOT NULL,
    Price          NUMBER,
    CONSTRAINT pk_product PRIMARY KEY (Product_id),
    CONSTRAINT chk_product_price CHECK (Price > 0)
);

-- Orders (#Customer_id, #Product_id, Quantity, Total_amount)
-- The primary key is made of the two foreign keys.
CREATE TABLE Orders (
    Customer_id    VARCHAR2(20),
    Product_id     VARCHAR2(20),
    Quantity       NUMBER,
    Total_amount   NUMBER,
    CONSTRAINT pk_orders PRIMARY KEY (Customer_id, Product_id),
    CONSTRAINT fk_orders_customer FOREIGN KEY (Customer_id)
        REFERENCES Customer (Customer_id),
    CONSTRAINT fk_orders_product FOREIGN KEY (Product_id)
        REFERENCES Product (Product_id)
);

-- -----------------------------------------------------
-- 2. Modification of the tables
-- -----------------------------------------------------

-- Add a column Category to the PRODUCT table
ALTER TABLE Product ADD Category VARCHAR2(20);

-- Add a column OrderDate to the ORDERS table, with today's date as default value
ALTER TABLE Orders ADD OrderDate DATE DEFAULT SYSDATE;
