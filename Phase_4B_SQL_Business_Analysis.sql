SELECT *
FROM ecommerce_final
LIMIT 10;

-- Orders that were delivered
SELECT * 
FROM ecommerce_final
WHERE order_status ='Delivered';

-- Total Revenue
SELECT Round (SUM(net_sales),2) AS Total_Revenue
FROM ecommerce_final
WHERE order_status ='Delivered';

-- What is the total profit and overall profit margin?
SELECT round(SUM(profit),2) AS Total_Profit ,round((SUM(profit)/SUM(net_sales))*100,2 )AS Profit_Margin_Percentage
FROM ecommerce_final
WHERE order_status='Delivered';

-- How many unique orders were successfully delivered?
SELECT COUNT(DISTINCT order_id) AS Total_Delivered_orders
FROM ecommerce_final
WHERE order_status='Delivered';

-- What is the average order value (AOV)?
SELECT ROUND(SUM(net_sales)/COUNT(DISTINCT order_id),2) AS Average_order_value
FROM ecommerce_final
WHERE order_status='Delivered';

-- Which product categories generate the highest revenue and profit?
SELECT category,
	ROUND(SUM(net_sales),2) AS Total_Revenue,
    ROUND(SUM(profit),2) AS Total_Profit
FROM ecommerce_final
WHERE order_status='Delivered'
GROUP BY category
ORDER BY Total_Revenue DESC;

-- Which region generate the highest revenue and profit?
SELECT region,
	ROUND(SUM(net_sales),2) AS Total_Revenue,
    ROUND(SUM(profit),2) AS Total_Profit
FROM ecommerce_final
WHERE order_status='Delivered'
GROUP BY region
ORDER BY Total_Revenue DESC;

-- How do discounts affect profitability?
SELECT discount_pct*100,
	COUNT(*) AS Total_Records,
    ROUND(AVG(profit),2)AS Average_Profit,
    ROUND(SUM(profit),2) AS Total_Proft
FROM ecommerce_final
WHERE order_status='Delivered'
GROUP BY discount_pct
ORDER BY Average_Profit DESC;
    
-- How does revenue change month by month?
SELECT
    MONTH(order_date) AS Sales_Month,
    MONTHNAME(order_date) AS Month_Name,
    ROUND(SUM(net_sales), 2) AS Total_Revenue
FROM ecommerce_final
WHERE order_status = 'Delivered'
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY Sales_Month;

-- Customer segment analysis
-- Which customer segment contributes the highest revenue and profit?
SELECT 
	customer_segment ,
    COUNT(DISTINCT(order_id)) AS Total_Orders,
    ROUND(SUM(net_sales),2) AS Total_Revenue,
    ROUND(SUM(profit),2) AS Total_profit
FROM ecommerce_final 
WHERE order_status='Delivered'
GROUP BY customer_segment
order by Total_Revenue DESC;

-- Which products generate below-average revenue?
SELECT
	product_name,
    ROUND(SUM(net_sales),2) AS Product_Revenue
FROM ecommerce_final
WHERE order_status ='Delivered'
GROUP BY product_name
HAVING SUM(net_sales)<
(SELECT AVG(Product_total)
    FROM
    (	SELECT SUM(net_sales)AS Product_Total
		FROM ecommerce_final
		WHERE order_status='Delivered'
        Group BY product_name
	)AS Product_Summary
 )
 Order BY Product_Revenue ASC;
 
 -- Identify high-value customers
 -- Which 10 customers have generated the highest revenue?
 SELECT 
	customer_id ,
    COUNT(distinct order_id)AS Total_Orders,
	ROUND(SUM(net_sales),2) AS Total_Revenue
 FROM ecommerce_final
 WHERE order_status='Delivered'
 Group BY customer_id
 ORDER BY Total_Revenue Desc
 LIMIT 10;
 
 -- Which products are generating an overall loss?
 SELECT 
	product_name,
    ROUND(SUM(net_sales),2) AS Total_Revenue,
    ROUND(SUM(profit),2) AS Total_Profit
FROM ecommerce_final
WHERE order_status='Delivered'
Group BY product_name
HAVING SUM(profit)<0
ORDER BY Total_Profit Asc;

-- How many loss-making records exist?
SELECT COUNT(*) AS Loss_Making_Records
FROM ecommerce_final
WHERE order_status = 'Delivered'
AND profit < 0;