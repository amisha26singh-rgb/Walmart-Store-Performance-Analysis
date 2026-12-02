-- WALMART CAPSTONE DATASET
-- Table already created/imported: walmart_clean
-- Checking the columns
PRAGMA table_info(walmart_clean);

-- Checking the total number of records
SELECT COUNT(*) AS records_loaded
FROM walmart_clean;
 --TOPIC 1: SELECT, DISTINCT AND ALIASES
-- QUESTION 1: Show the full list of Walmart stores
SELECT *
FROM walmart_clean;

-- The management team needs Store ID, Region and Store Format
SELECT Store_ID, Region, Store_Format
FROM walmart_clean;

-- QUESTION 2: Which regions are present in the Walmart dataset?
SELECT DISTINCT Region
FROM walmart_clean;

-- QUESTION 3: Which Region and Store Format combinations exist?
SELECT DISTINCT Region, Store_Format
FROM walmart_clean;

-- Using aliases: change column names in the report
SELECT
    Store_ID AS "STORE ID",
    Monthly_Sales_USD_K AS "MONTHLY SALES",
    Operating_Margin_Pct AS "OPERATING MARGIN"
FROM walmart_clean;
-- TOPIC 2: WHERE CLAUSE AND FILTERING
-- QUESTION 4: List all stores from the West region
SELECT Store_ID, Region, Store_Format
FROM walmart_clean
WHERE Region = 'West';

-- QUESTION 5: Show records that are not from the West region
SELECT Store_ID, Region, Store_Format
FROM walmart_clean
WHERE Region != 'West';

-- QUESTION 6: Which records have monthly sales of 1000 or more?
SELECT Store_ID, Month, Monthly_Sales_USD_K
FROM walmart_clean
WHERE Monthly_Sales_USD_K >= 1000;
-- USING AND, OR AND NOT
-- QUESTION 7: Show records with stockout rate above 5
-- and customer satisfaction below 7
SELECT
    Store_ID,
    Region,
    Stockout_Rate_Pct,
    Customer_Satisfaction_Score
FROM walmart_clean
WHERE Stockout_Rate_Pct > 5
  AND Customer_Satisfaction_Score < 7;

-- Show records from the East or West region
SELECT Store_ID, Region, Store_Format
FROM walmart_clean
WHERE Region = 'East'
   OR Region = 'West';

-- Show records that are not from the Supercenter store format
SELECT Store_ID, Store_Format
FROM walmart_clean
WHERE NOT Store_Format = 'Supercenter';

-- Show stores that are not in the West region
-- and have monthly sales below 1000
SELECT
    Store_ID,
    Region,
    Monthly_Sales_USD_K
FROM walmart_clean
WHERE NOT Region = 'West'
  AND Monthly_Sales_USD_K < 1000;
-- USING BETWEEN, IN AND NOT IN OPERATORS
-- QUESTION 1: Show records with monthly sales
-- between 500 and 1500
SELECT
    Store_ID,
    Month,
    Monthly_Sales_USD_K
FROM walmart_clean
WHERE Monthly_Sales_USD_K BETWEEN 500 AND 1500;

-- QUESTION 2: Show records from East, West and North regions
SELECT
    Store_ID,
    Region,
    Monthly_Sales_USD_K
FROM walmart_clean
WHERE Region IN ('East', 'West', 'North');

-- QUESTION 3: Show all records that are not from
-- the East or West regions
SELECT *
FROM walmart_clean
WHERE Region NOT IN ('East', 'West');

-- Show records with stockout rate between 3 and 8
SELECT
    Store_ID,
    Region,
    Stockout_Rate_Pct
FROM walmart_clean
WHERE Stockout_Rate_Pct BETWEEN 3 AND 8;

-- Show records from selected store formats
SELECT
    Store_ID,
    Store_Format
FROM walmart_clean
WHERE Store_Format IN (
    'Supercenter',
    'Neighborhood Market'
);

-- Show records excluding selected store formats
SELECT
    Store_ID,
    Store_Format
FROM walmart_clean
WHERE Store_Format NOT IN (
    'Supercenter',
    'Neighborhood Market'
);
