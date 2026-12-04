# Data Definition Language (DDL) Checkpoint

**Author:** Hakim Athamnia ([@hakimathamnia](https://github.com/hakimathamnia)) · GoMyCode – Relational Databases

Creation of a small database (customers, products and orders) with **SQL DDL commands**, following the relational model and the data types given in the checkpoint. The script is written for **Oracle** (`VARCHAR2`, `NUMBER`, `SYSDATE`).

## Relational model

- **Customer** (<u>Customer_id</u>, Customer_Name, Customer_Tel)
- **Product** (<u>Product_id</u>, Product_Name, Price)
- **Orders** (<u>#Customer_id, #Product_id</u>, Quantity, Total_amount)

## Data types and constraints

| Table | Column | Data type | Constraint |
|---|---|---|---|
| Customer | Customer_id | VARCHAR2(20) | Primary key |
| Customer | Customer_Name | VARCHAR2(20) | NOT NULL |
| Customer | Customer_Tel | NUMBER | – |
| Product | Product_id | VARCHAR2(20) | Primary key |
| Product | Product_Name | VARCHAR2(20) | NOT NULL |
| Product | Price | NUMBER | Positive value → `CHECK (Price > 0)` |
| Orders | Customer_id | VARCHAR2(20) | Foreign key → Customer |
| Orders | Product_id | VARCHAR2(20) | Foreign key → Product |
| Orders | Quantity | NUMBER | – |
| Orders | Total_amount | NUMBER | – |

In the relational model, both `#Customer_id` and `#Product_id` are underlined in Orders. So the primary key of Orders is the **pair (Customer_id, Product_id)**, and each column is also a foreign key.

## The script: [`ddl.sql`](ddl.sql)

### 1. Creating the tables

The order matters: `Customer` and `Product` are created first, because `Orders` references them.

```sql
CREATE TABLE Customer (
    Customer_id    VARCHAR2(20),
    Customer_Name  VARCHAR2(20) NOT NULL,
    Customer_Tel   NUMBER,
    CONSTRAINT pk_customer PRIMARY KEY (Customer_id)
);

CREATE TABLE Product (
    Product_id     VARCHAR2(20),
    Product_Name   VARCHAR2(20) NOT NULL,
    Price          NUMBER,
    CONSTRAINT pk_product PRIMARY KEY (Product_id),
    CONSTRAINT chk_product_price CHECK (Price > 0)
);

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
```

I gave a name to every constraint (`pk_...`, `fk_...`, `chk_...`). If an insert breaks a rule, Oracle shows this name in the error, so it is easier to understand which rule was broken.

### 2. Modifying the tables

```sql
-- Add a column Category to the PRODUCT table
ALTER TABLE Product ADD Category VARCHAR2(20);

-- Add a column OrderDate to the ORDERS table, with SYSDATE as default value
ALTER TABLE Orders ADD OrderDate DATE DEFAULT SYSDATE;
```

With `DEFAULT SYSDATE`, if an order is inserted without a date, Oracle automatically stores the current date.

## What the constraints protect

| Action | Result |
|---|---|
| Insert a customer without a name | refused (`NOT NULL`) |
| Insert a product with a price of 0 or less | refused (`chk_product_price`) |
| Insert the same customer/product pair twice in Orders | refused (`pk_orders`) |
| Insert an order for a customer or a product that does not exist | refused (`fk_orders_customer` / `fk_orders_product`) |
| Insert an order without `OrderDate` | accepted, the date of the day is stored |

## Run it

Open `ddl.sql` in an Oracle tool (Oracle Live SQL, SQL Developer or SQL\*Plus) and run the whole script.
