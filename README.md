# Zepto Inventory Data Analysis using PostgreSQL

## Project Overview

This project analyzes Zepto inventory data using PostgreSQL to understand product availability, inventory value, stockout patterns, pricing, and discount trends.

The analysis focuses on converting raw inventory data into meaningful business insights using SQL.

## Business Objectives

- Identify categories with high stockout rates
- Find high-value inventory
- Identify products that are out of stock
- Analyze products with high MRP and stockout status
- Compare inventory value across categories
- Identify top products by inventory value
- Analyze discount patterns across categories
- Identify products with the largest price reductions
- Detect inconsistencies between MRP, discount percentage, and selling price

## SQL Analysis Performed

### Data Exploration

- Count total records
- Inspect sample records
- Check for NULL values
- Identify product categories
- Compare in-stock and out-of-stock products
- Identify products appearing across multiple SKUs

### Data Cleaning

- Identify products with zero MRP or selling price
- Remove invalid MRP records
- Convert prices from paise to rupees

### Business Insights

1. Which categories have the highest out-of-stock rate?
2. What are the products with high MRP but out of stock?
3. Which products are currently out of stock?
4. Which categories have the highest inventory value?
5. Which products have the highest inventory value?
6. Which categories have both high inventory value and high stockout rate?
7. What are the top 3 products in each category by inventory value?
8. Which categories offer the highest average discount?
9. Which products have the largest absolute price reduction?
10. Which products have a mismatch between actual selling price and the expected price based on MRP and discount?

## SQL Concepts Used

- SELECT and filtering
- GROUP BY
- Aggregate functions
- CASE expressions
- Common Table Expressions (CTEs)
- Subqueries
- Window functions
- DENSE_RANK()
- Conditional aggregation using FILTER
- Percentage calculations
- Data validation
- Business-oriented SQL analysis

## Tools

- PostgreSQL
- SQL
- GitHub

## Project Files

- `Zepto_Inventory_Data_Analysis.sql` — Complete PostgreSQL analysis
- `zepto_v2.csv` — Zepto inventory dataset

## Key Takeaway

The analysis demonstrates how PostgreSQL can be used to transform raw inventory data into actionable insights related to inventory management, product availability, pricing, discounts, and stockout risk.

## Key Insights

- The analysis contains 3,731 valid product records after removing records with zero MRP.
- 453 products are currently marked as out of stock.
- Biscuits has the highest out-of-stock rate at approximately 28.57%.
- Cooking Essentials has the highest inventory value among the categories, followed by Munchies.
- Fruits & Vegetables has the highest average discount at approximately 15.46%.
- High-value products were identified by combining available quantity with selling price.
- The analysis also identified products where the actual selling price does not match the expected price calculated from MRP and discount percentage.

## Business Recommendations

### 1. Prioritize High Stockout Categories
Categories with high stockout rates should receive greater attention during inventory planning and replenishment.

### 2. Monitor High-Value Inventory
Categories holding large amounts of inventory value should be monitored regularly to avoid excessive capital being tied up in inventory.

### 3. Review Discount Strategy
Categories with high average discounts should be reviewed to understand whether the discounts are supporting inventory objectives effectively.

### 4. Prioritize High-Value Products
Products with high inventory value should receive closer monitoring because they represent a larger amount of inventory value.

### 5. Improve Data Quality
Products with inconsistencies between MRP, discount percentage, and selling price should be investigated before using the data for further business decisions.
