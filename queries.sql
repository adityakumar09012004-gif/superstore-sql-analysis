
/* ==========================================================
   SUPERSTORE SALES - SQL PORTFOLIO PROJECT
   Database: SuperstoreDB | Table: Orders
   ========================================================== */
SELECT TOP 10 * FROM Orders;




    -- Row count
    SELECT COUNT(*) AS total_row FROM Orders;

    -- NULL check on key columns
    SELECT 
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS Null_Sales,
    SUM(CASE WHEN Discount IS NULL THEN 1 ELSE 0 END ) AS Null_Discount,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS Null_Profit
    FROM Orders

    -- Duplicate Row_ID check (should be 0)
    SELECT Row_Id , COUNT (*) AS cnt 
    FROM Orders
    GROUP BY Row_ID
    HAVING COUNT (*) > 1 ; 

    -- Date range sanity check
   SELECT MIN(Order_Date) AS Earliest, MAX (Order_Date) AS Latest FROM Orders

   
   
   -- Q1: Yearly + Monthly Sales & Profit Trend
   SELECT 
   YEAR (Order_Date) as Order_year ,
   MONTH (Order_Date) AS Order_Month,
   CAST (SUM (Sales) AS DECIMAL (12,2)) AS Monthly_sales,
   CAST (SUM (Profit) AS DECIMAL (12,2)) AS Monthly_profits
   FROM Orders
   GROUP BY  YEAR (Order_Date), MONTH (Order_Date)
   ORDER BY Order_year, Order_Month

   -- Q2: Category & Sub-Category Profitability 
   SELECT 
   Category, 
   Sub_Category , 
   CAST (SUM (Sales) AS DECIMAL (10,2) )AS Total_sales,
   CAST ( SUM (Profit)AS DECIMAL (10,2) ) AS Total_profit,
   CAST(SUM(Profit) * 100.0 / NULLIF( SUM(Sales), 0) as DECIMAL (6,2)) AS Profit_MariginPct
   FROM Orders
   GROUP BY Category, Sub_Category
   Order by Total_profit
   

   -- Q3: Top 10 Customers by Profit (window function)
SELECT *
FROM
(SELECT 
Customer_ID,
Customer_Name,
ROUND (SUM (Sales) , 2 ) AS total_sales,
ROUND (SUM (profit)  , 2 ) as total_profit,
RANK() OVER (ORDER BY SUM(PROFIT) desc )AS Profit_rank
FROM Orders
GROUP BY Customer_ID, Customer_name) ranked
WHERE Profit_rank <= 10;


-- Q4: Region & State Performance
SELECT Region, State ,
ROUND (SUM (Sales) , 2 ) AS total_sales,
ROUND (SUM (profit)  , 2 ) as total_profit,
COUNT(DISTINCT  Order_ID) AS Total_orders
FROM Orders
GROUP BY Region , State
ORDER BY total_profit DESC;

-- Bonus Query: Discount ka Profit pe impact
SELECT
    CASE 
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount <= 0.2 THEN 'Low Discount (0-20%)'
        WHEN Discount <= 0.4 THEN 'Medium Discount (20-40%)'
        ELSE 'High Discount (40%+)'
    END AS DiscountBand,
    COUNT(*) AS TotalOrders,
    CAST(SUM(Sales)  AS DECIMAL(12,2)) AS TotalSales,
    CAST(SUM(Profit) AS DECIMAL(12,2)) AS TotalProfit,
    CAST(AVG(Profit) AS DECIMAL(12,2)) AS AvgProfitPerOrder
FROM Orders
GROUP BY 
    CASE 
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount <= 0.2 THEN 'Low Discount (0-20%)'
        WHEN Discount <= 0.4 THEN 'Medium Discount (20-40%)'
        ELSE 'High Discount (40%+)'
    END
ORDER BY AvgProfitPerOrder DESC;
