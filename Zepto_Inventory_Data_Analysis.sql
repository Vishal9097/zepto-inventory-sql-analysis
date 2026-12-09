-- =====================================================
-- ZEPTO INVENTORY ANALYSIS
-- PostgreSQL
-- =====================================================

DROP TABLE IF EXISTS zepto;

--TABLE CREATION
CREATE TABLE zepto(
sku_id SERIAL PRIMARY KEY,
Category VARCHAR(100),
name VARCHAR(100) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INT,
discountedSellingPrice NUMERIC(8,2),
weightInGms INT,
outOfStock BOOLEAN,
quantity INT
);

-- =====================================================
-- DATA EXPLORATION
-- =====================================================

--Count of Rows
SELECT COUNT(*) as total_rows FROM zepto;

--Sample data
SELECT * FROM zepto
LIMIT 10;

--Null values check
SELECT * FROM zepto
WHERE category IS NULL
OR
name IS NULL
OR
mrp IS NULL
OR 
discountpercent IS NULL
OR 
availablequantity IS NULL
OR 
discountedsellingprice IS NULL
OR 
weightingms IS NULL
OR 
outofstock IS NULL
OR
quantity IS NULL;

--Different product categories
SELECT DISTINCT category
FROM zepto
ORDER BY category;

-- Products in stock vs out of stock
SELECT outofstock,COUNT(sku_id) as product_count
FROM zepto
GROUP BY outofstock;

--Product name present multiple times
SELECT name,COUNT(sku_id) as number_of_skus
FROM zepto
GROUP BY name
HAVING COUNT(sku_id)>1
ORDER BY number_of_skus DESC;

-- =====================================================
-- DATA CLEANING
-- =====================================================

--Product with mrp=0 or discountedsellingprice=0
SELECT * FROM zepto
WHERE mrp = 0 OR discountedsellingprice = 0;

DELETE FROM zepto
WHERE mrp = 0 ;

--Convert paise to rupees
UPDATE zepto
SET mrp=mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0;

SELECT mrp,discountedsellingprice FROM zepto;

-- =====================================================
--BUSINESS INSIGHT QUERIES
-- =====================================================

-- =========================================================
--Q1. Which categories have the highest out-of-stock rate?
-- =========================================================
SELECT
    category,
    COUNT(*) AS total_products,
    COUNT(*) FILTER (WHERE outofstock = TRUE) AS out_of_stock_products,
    ROUND(100.0 * COUNT(*) FILTER (WHERE outofstock = TRUE)/ COUNT(*),2) AS out_of_stock_rate
FROM zepto
GROUP BY category
ORDER BY out_of_stock_rate DESC;

-- =========================================================
--Q2. What are the Products with High MRP but Out of Stock?
-- =========================================================
SELECT DISTINCT name,mrp
FROM zepto
WHERE outofstock = true
ORDER BY mrp DESC
LIMIT 10;

-- =====================================================
--Q3. Which products are currently out of stock?
-- =====================================================
SELECT category,name,availablequantity,discountedsellingprice 
FROM zepto
WHERE outofstock = TRUE
ORDER BY category, name;

-- =======================================================
--Q4. Which categories have the highest inventory value?
-- =======================================================
SELECT
    category,
    ROUND(SUM(availablequantity * discountedsellingprice),2) AS inventory_value
FROM zepto
GROUP BY category
ORDER BY inventory_value DESC;

-- =====================================================
--Q5. Which products have the highest inventory value?
-- =====================================================
SELECT
    category,name,availablequantity,discountedsellingprice,
    ROUND(availablequantity * discountedsellingprice ,2) AS inventory_value
FROM zepto
WHERE availablequantity > 0
ORDER BY inventory_value DESC
LIMIT 20;

-- ===========================================================================
--Q6. Which categories have BOTH high inventory value and high stockout rate?
-- ===========================================================================
WITH category_metrics AS (
    SELECT category,
        SUM(availablequantity) AS available_units,
        SUM(availablequantity * discountedsellingprice) AS inventory_value,
		ROUND(100.0 * COUNT(*) FILTER (WHERE outofstock = TRUE) / COUNT(*),2) AS stockout_rate
    FROM zepto
    GROUP BY category
)

SELECT category,available_units,inventory_value,stockout_rate
FROM category_metrics
-- WHERE stockout_rate > (SELECT AVG(stockout_rate) FROM category_metrics)
-- AND inventory_value > (SELECT AVG(inventory_value) FROM category_metrics)
ORDER BY inventory_value DESC,stockout_rate DESC;


-- =====================================================================
--Q7. What are the top 3 products in each category by inventory value?
-- =====================================================================
WITH product_inventory AS (
    SELECT
        category,name,availablequantity,
        ROUND(availablequantity * discountedsellingprice,2) AS inventory_value
    FROM zepto
),
ranked_products AS (
    SELECT *,
        DENSE_RANK() OVER (PARTITION BY category ORDER BY inventory_value DESC) AS product_rank
    FROM product_inventory
)

SELECT category,name,availablequantity,inventory_value,product_rank
FROM ranked_products
WHERE product_rank <= 3
ORDER BY category, product_rank;

-- ========================================================
--Q8. Which categories offer the highest average discount?
-- ========================================================
SELECT category,ROUND(AVG(discountpercent), 2) AS avg_discount,
    MAX(discountpercent) AS max_discount,
    MIN(discountpercent) AS min_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC;

-- =============================================================
--Q9. Which products have the largest absolute price reduction?
-- =============================================================
SELECT category,name,mrp,discountpercent,discountedsellingprice,
	 (mrp - discountedsellingprice) AS discount_amount
FROM zepto
ORDER BY discount_amount DESC
LIMIT 20;

-- ====================================================================================================
--Q10. Identify products where the actual selling price doesn't match the MRP and discount calculation
-- ====================================================================================================
SELECT category,name,mrp,discountpercent,discountedsellingprice,
     ROUND((mrp * (1 - discountpercent / 100.0)),2) AS expected_selling_price
FROM zepto
WHERE ABS(discountedsellingprice - ROUND(mrp * (1 - discountpercent / 100.0),2)) > 1;