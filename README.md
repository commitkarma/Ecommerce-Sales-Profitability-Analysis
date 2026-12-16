# E-commerce Sales and Profitability Analysis

## 1. Project Overview

This project analyses e-commerce sales data to understand revenue trends, profitability, product performance, customer segments and regional sales performance.

The objective is to identify business insights that can help businesses understand sales performance and make better decisions.

The project follows an end-to-end data analytics workflow using Excel, Python, MySQL and Power BI.

## 2. Tools and Technologies

- **Microsoft Excel:** Initial data exploration, data quality checks and duplicate checks.
- **Python:** Data cleaning and exploratory data analysis using Pandas, NumPy, Matplotlib and Seaborn.
- **MySQL:** Database validation and business analysis using SQL queries.
- **Power BI:** Dashboard development, KPI reporting and data visualisation.

## 3. Dataset Description

- Dataset contains 1,590 order-item records.
- Covers e-commerce transactions for the year 2025.
- Includes information about orders, products, customers, sales, discounts, profit, regions and order status.
- The dataset is at the **order-item level**, meaning one order can contain multiple products and therefore appear in multiple rows.

The dataset is synthetic and created for learning and portfolio demonstration purposes.

## 4. Project Workflow

### Phase 1: Excel Data Exploration

- Explored the dataset and reviewed its structure.
- Performed initial data quality checks.
- Checked for duplicate records.
- Validated important data fields.

### Phase 2: Python Data Cleaning

- Loaded and inspected the dataset using Pandas.
- Checked missing values and duplicate records.
- Validated numerical columns and data types.
- Handled missing customer segment values.
- Retained missing shipping-day values rather than making unsupported assumptions.
- Prepared the cleaned dataset for further analysis.

### Phase 3: Exploratory Data Analysis (EDA)

- Calculated key business KPIs.
- Analysed monthly sales trends.
- Identified the top 10 products by revenue.
- Identified the top 10 products by total profit.
- Compared product revenue and profitability.

### Phase 4: SQL Analysis

**A. Database Setup and Data Validation**

- Created the MySQL database and imported the cleaned dataset.
- Checked table structure and record counts.
- Checked missing values.
- Validated order-item ID uniqueness after importing data into MySQL.
- Analysed order status distribution.

**B. Business Analysis**

- Calculated total revenue, total profit and profit margin.
- Calculated unique delivered orders and Average Order Value (AOV).
- Performed category-wise and region-wise revenue and profit analysis.
- Analysed monthly revenue trends.
- Examined the relationship between discount levels and profitability.
- Analysed customer segments based on revenue, profit and order count.
- Identified the top 10 high-value customers by revenue.
- Identified products generating an overall loss.
- Identified loss-making order-item records.

### Phase 5: Power BI Dashboard

Developed a dashboard to present key business performance indicators and sales trends.

**Key Performance Indicators (KPIs):**
- Total Revenue
- Total Profit
- Total Orders
- Quantity Sold
- Average Order Value
- Profit Margin

**Dashboard Visualisations:**
- Monthly Revenue Trend
- Revenue by Product Category
- Revenue by Region
- Order Status Distribution (Donut Chart)
- Overall Profit Margin (Gauge)

The Order Status Distribution visual shows the proportion of delivered, returned and cancelled order-item records.

## 5. Key Business Findings

| KPI | Result |
|---|---:|
| Total Revenue | Approximately ₹86.17 lakh |
| Total Profit | Approximately ₹12.83 lakh |
| Profit Margin | 14.89% |
| Unique Delivered Orders | 898 |
| Quantity Sold | 3,612 |
| Average Order Value | Approximately ₹9,600 |

**Additional Findings:**

- August recorded the highest monthly revenue.
- December recorded the lowest monthly revenue.
- Notebook Set generated the highest total profit among the products analysed.
- Art Supplies generated the highest revenue among the top 10 products by revenue.
- Average profit declined as discount levels increased in the analysed data, becoming negative at the 30% discount level.
- The West region recorded the highest revenue in the Power BI analysis.
- Books & Stationery was the highest-revenue category in the Power BI analysis.

## 6. Important Data Analysis Observation

The dataset contains 1,590 order-item records, but only 898 unique delivered orders.

This difference occurs because one order can contain multiple products and therefore multiple order-item records.

To avoid overcounting, `COUNT(DISTINCT order_id)` was used to calculate the number of unique delivered orders.

Order Status Distribution percentages are calculated using all 1,590 order-item records, not unique orders.

## 7. Project Files

| File | Description |
|---|---|
| Phase_1_Excel_Data_Exploration.xlsx | Excel data exploration |
| Phase_2_Python_Data_Cleaning.ipynb | Python data cleaning |
| Phase_3_Exploratory_Data_Analysis.ipynb | Python EDA |
| Phase_4A_SQL_Setup_and_Data_Validation.sql | SQL database setup and validation |
| Phase_4B_SQL_Business_Analysis.sql | SQL business analysis |
| Phase_5_Ecommerce_Dashboard.pbix | Power BI dashboard |
| Phase_5_Dashboard_Screenshot.png | Dashboard preview |

## 8. Conclusion

This project demonstrates an end-to-end data analytics workflow, covering data exploration, cleaning, exploratory analysis, SQL-based business analysis and Power BI dashboard development.

It provided practical experience in working with structured data, validating records, writing SQL queries, calculating business KPIs and communicating insights through visualisations.

## 9. Disclaimer

This project uses a synthetic e-commerce dataset created for learning and portfolio demonstration purposes.
