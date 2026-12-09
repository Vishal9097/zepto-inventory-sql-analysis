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
