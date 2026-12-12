-- Chennai Housing Intelligence System
-- Author: Vishaka S
-- Database: MySQL

-- Query 1: Average Property Price by Area

SELECT
    l.area_name,
    ROUND(AVG(f.sales_price), 2) AS avg_sales_price
FROM Fact_Property_Sales f
INNER JOIN Dim_Location l
    ON f.location_id = l.location_id
GROUP BY l.area_name
ORDER BY avg_sales_price DESC;
