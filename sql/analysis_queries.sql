CREATE DATABASE superstore_db;
USE superstore_db;

CREATE TABLE superstore (
    Row_ID INT,
    Order_ID VARCHAR(20),
    Order_Date VARCHAR(20),
    Ship_Date VARCHAR(20),
    Ship_Mode VARCHAR(20),
    Customer_ID VARCHAR(20),
    Customer_Name VARCHAR(100),
    Segment VARCHAR(20),
    City VARCHAR(50),
    State VARCHAR(50),
    Country VARCHAR(50),
    Postal_Code VARCHAR(20),
    Market VARCHAR(30),
    Region VARCHAR(30),
    Product_ID VARCHAR(20),
    Category VARCHAR(30),
    Sub_Category VARCHAR(30),
    Product_Name VARCHAR(200),
    Sales DECIMAL(10,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(10,2),
    Shipping_Cost DECIMAL(10,2),
    Order_Priority VARCHAR(20)
)
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;



LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Global_Superstore2.csv'
INTO TABLE superstore
CHARACTER SET latin1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
  Row_ID,
  Order_ID,
  @order_date,
  @ship_date,
  Ship_Mode,
  Customer_ID,
  Customer_Name,
  Segment,
  City,
  State,
  Country,
  Postal_Code,
  Market,
  Region,
  Product_ID,
  Category,
  Sub_Category,
  Product_Name,
  Sales,
  Quantity,
  Discount,
  Profit,
  Shipping_Cost,
  Order_Priority
)
SET
  Order_Date = STR_TO_DATE(@order_date, '%d-%m-%Y'),
  Ship_Date  = STR_TO_DATE(@ship_date,  '%d-%m-%Y');


SELECT * FROM superstore
WHERE ROW_ID<6 ; 

-- FREQUENCY OF EACH CUSTOMER 
SELECT CUSTOMER_ID , CUSTOMER_NAME , COUNT(CUSTOMER_ID) AS order_count
FROM Superstore 
GROUP BY CUSTOMER_ID, CUSTOMER_NAME
ORDER BY order_count DESC ; 


-- Profit margin in each bucket --
SELECT
    frequency_bucket,
    COUNT(*) AS customer_count,
    SUM(total_sales) AS total_revenue,
    SUM(total_profit) AS total_profit,
    ROUND(SUM(total_profit) / SUM(total_sales), 4)*100 AS profit_margin
FROM (
    SELECT
        CUSTOMER_ID,
        COUNT(*) AS order_count,
        SUM(SALES) AS total_sales,
        SUM(PROFIT) AS total_profit,
        CASE
            WHEN COUNT(*) >= 20 THEN 'High Frequency'
            WHEN COUNT(*) BETWEEN 10 AND 19 THEN 'Medium Frequency'
            ELSE 'Low Frequency'
        END AS frequency_bucket
    FROM Superstore
    GROUP BY CUSTOMER_ID
) t
GROUP BY frequency_bucket
ORDER BY total_revenue DESC;



-- customer segment  profits in each year - 
WITH customer_segments AS (
    SELECT
        CUSTOMER_ID,
        YEAR(`Order Date`) AS order_year,
        SUM(PROFIT) AS total_profit,
        COUNT(*) AS order_count,
        CASE
            WHEN COUNT(*) >= 20 THEN 'High Frequency'
            WHEN COUNT(*) BETWEEN 10 AND 19 THEN 'Medium Frequency'
            ELSE 'Low Frequency'
        END AS customer_segment
    FROM Superstore
    GROUP BY CUSTOMER_ID, YEAR(`Order Date`)
),
yearly_segment_profit AS (
    SELECT
        order_year,
        customer_segment,
        SUM(total_profit) AS segment_profit
    FROM customer_segments
    GROUP BY order_year, customer_segment
)
SELECT
    order_year,
    customer_segment,
    segment_profit
FROM (
    SELECT
        order_year,
        customer_segment,
        segment_profit,
        RANK() OVER (
            PARTITION BY order_year
            ORDER BY segment_profit DESC
        ) AS rnk
    FROM yearly_segment_profit
) ranked
WHERE rnk = 1
ORDER BY order_year;

-- Customer distribution Accross Countries
SELECT Country, 
       count(DISTINCT Customer_Id) AS num_Customers,
       ROUND(count(DISTINCT Customer_Id)*100.0/SUM(count(DISTINCT Customer_Id))over(),2) AS Customer_percentage
FROM superstore 
GROUP BY Country
order by num_Customers DESC

-- Country with Top sales
SELECT Country, SUM(Sales) as total_sales
FROM SUPERSTORE
GROUP BY Country
order by  total_sales DESC ; 


-- top 5 profit-making product types on a yearly basis

WITH yearly_profit AS (
    SELECT
        YEAR(Order_Date) AS year,
        Sub_Category,
        SUM(Profit) AS total_profit
    FROM superstore
    GROUP BY YEAR(Order_Date), Sub_Category
),
ranked_products AS (
    SELECT
        year,
        Sub_Category,
        total_profit,
        RANK() OVER (
            PARTITION BY year
            ORDER BY total_profit DESC
        ) AS profit_rank
    FROM yearly_profit
)
SELECT
    year,
    Sub_Category,
    ROUND(total_profit, 2) AS total_profit
FROM ranked_products
WHERE profit_rank <= 5
ORDER BY year, total_profit DESC;

-- subcategories in every category

SELECT DISTINCT Category, Sub_Category
FROM superstore 
ORDER BY Category, Sub_Category;


-- Sub-Category Count Per Category
SELECT
    Category,
    COUNT(DISTINCT Sub_Category) AS subcategory_count
FROM superstore
GROUP BY Category;

-- Loss-Making Sub-Categories-- 
SELECT
    Category,
    Sub_Category,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY Category, Sub_Category
HAVING SUM(Profit) < 0
ORDER BY total_profit;





