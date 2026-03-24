create database customerorders;
use customerorders;
CREATE TABLE Orders (
    Order_ID VARCHAR(50),
    Customer_ID VARCHAR(50),
    Sales_Amount VARCHAR(50),
    Order_Date VARCHAR(50)
);
INSERT INTO Orders (Order_ID, Customer_ID, Sales_Amount, Order_Date) VALUES
('O101', 'C001', '4500', '12-01-2024'),
('O102', 'C002', 'Null', '15-01-2024'),
('O103', 'C003', '3200', '2024/01/18'),
('O101', 'C001', '4500', '12-01-2024'),
('O104', 'C004', 'Three Thousand', '20-01-2024'),
('O105', 'C005', '5100', '25-01-2024');

select * from orders;






## Q3. Missing Value Analysis
## Which column(s) contain missing values?
## a) List the affected records

# ANSWER 
SELECT *
FROM Orders
WHERE Sales_Amount IS NULL
   OR Sales_Amount = 'Null';
   
   
   
   
   
   
   ## Q4. Data Type Validation
## Identify records where Sales_Amount violates expected data type rules.

##b) What would happen if this dataset is loaded into a SQL table with Sales_Amount as DECIMAL?
   
   ## ANSWER
## a) Which record(s) will fail numeric validation?  

   SELECT *
FROM Orders
WHERE Sales_Amount NOT REGEXP '^[0-9]+$';
   
##b) What would happen if this dataset is loaded into a SQL table with Sales_Amount as DECIMAL?
   
   CREATE TABLE Orders_Clean (
    Order_ID VARCHAR(50),
    Customer_ID VARCHAR(50),
    Sales_Amount DECIMAL(10,2),
    Order_Date DATE
);
   INSERT INTO Orders_Clean (Order_ID, Customer_ID, Sales_Amount, Order_Date)
SELECT 
    Order_ID,
    Customer_ID,
    CAST(TRIM(Sales_Amount) AS DECIMAL(10,2)) AS Sales_Amount,
    CASE
        WHEN Order_Date LIKE '%-%' THEN STR_TO_DATE(Order_Date,'%d-%m-%Y')
        WHEN Order_Date LIKE '%/%' THEN STR_TO_DATE(Order_Date,'%Y/%m/%d')
    END AS Order_Date
FROM Orders
WHERE TRIM(Sales_Amount) REGEXP '^[0-9]+$';

   SELECT *
FROM Orders
WHERE TRIM(Sales_Amount) NOT REGEXP '^[0-9]+$';
   
   
   
   
   
## Q5. Date Format Consistency
## a) List all date formats present in the dataset

# ANSWER - 
SELECT 
    Order_ID, Order_Date
FROM
    Orders
WHERE
    Order_Date LIKE '%/%'
        OR Order_Date LIKE '%-%';
   
   
   
   
   
   
   
   ## Q10. BI Impact Scenario
## Assume this dataset was loaded without cleaning and connected to a BI dashboard
## b) Which records specifically would cause misleading insights?

# ANSWER - 
## 1. Duplicate Record (Order_ID)

SELECT *
FROM Orders
WHERE Order_ID IN (
    SELECT Order_ID
    FROM Orders
    GROUP BY Order_ID
    HAVING COUNT(*) > 1
);

## 2. Missing Sales Amount

SELECT *
FROM Orders
WHERE Sales_Amount IS NULL
   OR Sales_Amount = 'Null';
   
   
   ## 3. Invalid Numeric Value
   
   SELECT *
FROM Orders
WHERE Sales_Amount NOT REGEXP '^[0-9]+$';

## Using these SQL queries, we can identify the records O101 (duplicate),
## O102 (missing value), and O104 (invalid numeric value) that would cause
## misleading insights in the BI dashboard.