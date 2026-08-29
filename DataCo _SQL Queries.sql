CREATE DATABASE DataCo;
USE DataCo;
SHOW TABLES;
SELECT *
FROM DataCo_cleaned_Supply_Chain_final;

DESCRIBE DataCo_cleaned_Supply_Chain_final;

# 1. What are the overall sales, profit, orders, and quantity?

SELECT
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit,
    COUNT(DISTINCT `Order Id`) AS Total_Orders,
    SUM(`Order Item Quantity`) AS Total_Quantity
FROM DataCo_cleaned_Supply_Chain_final;

# 2) Which product categories generate the highest sales and profit?

SELECT
    `Category Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit,
    SUM(`Order Item Quantity`) AS Quantity_Sold
FROM DataCo_cleaned_Supply_Chain_final
GROUP BY `Category Name`
ORDER BY Total_Sales DESC;

# 3) Which regions generate the highest sales and profit?

SELECT
    `Order Region`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit,
    COUNT(DISTINCT `Order Id`) AS Total_Orders
FROM DataCo_cleaned_Supply_Chain_final
GROUP BY `Order Region`
ORDER BY Total_Sales DESC;

# 4) Which products generate the most revenue?

SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit,
    SUM(`Order Item Quantity`) AS Quantity_Sold
FROM DataCo_cleaned_Supply_Chain_final
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;

# 5) Which products are generating negative profit?

SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit
FROM DataCo_cleaned_Supply_Chain_final
GROUP BY `Product Name`
HAVING SUM(`Order Profit Per Order`) < 0
ORDER BY Total_Profit ASC;

# 6) Which customer segment generates the most sales and profit?

SELECT
    `Customer Segment`,
    COUNT(DISTINCT `Customer Id`) AS Total_Customers,
    COUNT(DISTINCT `Order Id`) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit
FROM DataCo_cleaned_Supply_Chain_final
GROUP BY `Customer Segment`
ORDER BY Total_Sales DESC;

# 7) Which shipping mode is used most frequently?

SELECT
    `Shipping Mode`,
    COUNT(DISTINCT `Order Id`) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit
FROM DataCo_cleaned_Supply_Chain_final
GROUP BY `Shipping Mode`
ORDER BY Total_Orders DESC;

# 8) How many orders are delivered late versus on time?

SELECT
    `Delivery Status`,
    COUNT(DISTINCT `Order Id`) AS Total_Orders
FROM DataCo_cleaned_Supply_Chain_final
GROUP BY `Delivery Status`
ORDER BY Total_Orders DESC;

SELECT
    `Delivery Status`,
    COUNT(DISTINCT `Order Id`) AS Total_Orders,
    ROUND(
        COUNT(DISTINCT `Order Id`) * 100.0 /
        (SELECT COUNT(DISTINCT `Order Id`)
         FROM DataCo_cleaned_Supply_Chain_final),
        2
    ) AS Order_Percentage
FROM DataCo_cleaned_Supply_Chain_final
GROUP BY `Delivery Status`;

# 9) How do sales and profit change over time?

SELECT
    `Order Year`,
    `Order Month`,
    `Order Month Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit
FROM DataCo_cleaned_Supply_Chain_final
GROUP BY
    `Order Year`,
    `Order Month`,
    `Order Month Name`
ORDER BY
    `Order Year`,
    `Order Month`;
    
# 10) Who are the highest-value customers?

SELECT
    `Customer Id`,
    `Customer Fname`,
    `Customer Lname`,
    `Customer Segment`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit,
    COUNT(DISTINCT `Order Id`) AS Total_Orders
FROM DataCo_cleaned_Supply_Chain_final
GROUP BY
    `Customer Id`,
    `Customer Fname`,
    `Customer Lname`,
    `Customer Segment`
ORDER BY Total_Sales DESC
LIMIT 10;