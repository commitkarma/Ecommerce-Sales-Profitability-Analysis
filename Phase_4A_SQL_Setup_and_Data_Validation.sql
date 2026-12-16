CREATE DATABASE ecommerce_analysis ;
USE ecommerce_analysis ;

SELECT DATABASE();
SHOW TABLES;

SELECT COUNT(*) AS total_rows 
FROM ecommerce_final;

DESCRIBE ecommerce_final;
SELECT
    COUNT(*) AS total_rows,
    SUM(order_item_id IS NULL) AS missing_item_id,
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(product_id IS NULL) AS missing_product_id,
    SUM(net_sales IS NULL) AS missing_sales,
    SUM(profit IS NULL) AS missing_profit
FROM ecommerce_final;

SELECT COUNT(*) AS total_records,
COUNT(DISTINCT order_item_id) AS unique_item_id
FROM ecommerce_final;

SELECT COUNT(*) AS total_records,
sum(shipping_days IS NULL) AS missing_shipping_days
from ecommerce_final;

SELECT shipping_days
FROM ecommerce_final;

SELECT
    COUNT(*) AS total_records,
    COUNT(shipping_days) AS non_missing_shipping,
    SUM(shipping_days IS NULL) AS missing_shipping
FROM ecommerce_final;

SELECT order_status, COUNT(*) AS record_count
FROM ecommerce_final
GROUP BY order_status;