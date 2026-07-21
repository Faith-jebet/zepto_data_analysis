COPY zepto (category, name, mrp, discountPercent, availableQuantity, discountedSellingPrice, weightInGms, outOfStock, quantity)
FROM 'C:\Users\Public\zepto_v2.csv' 
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'WIN1252');

SELECT * FROM zepto LIMIT 10;

-- data exploration
-- count of rows

SELECT COUNT(*) FROM zepto;

-- null values
SELECT * FROM zepto 
WHERE name is NULL
OR 
category is NULL
OR 
mrp is NULL
OR 
discountPercent is NULL
OR 
availableQuantity is NULL
OR 
discountedSellingPrice is NULL
OR 
weightingms is NULL
OR 
outofstock is NULL
OR 
quantity is NULL;

-- different product categories
SELECT DISTINCT category
FROM zepto
ORDER BY category;

-- products in stock vs out of stock
SELECT outOfStock, COUNT(sku_id)
FROM zepto
GROUP BY outOfStock;

-- product names present multiple times
SELECT name, COUNT(sku_id) as "Number of SKUs"
from zepto
GROUP BY name
HAVING count(sku_id) > 1
ORDER BY count(sku_id) DESC;

-- data cleaning

-- products with price = 0
SELECT * FROM zepto 
WHERE mrp = 0 OR discountedSellingPrice = 0;

DELETE FROM zepto 
WHERE mrp = 0;

-- convert paise to rupees
UPDATE zepto
SET mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;

SELECT mrp, discountedSellingPrice FROM zepto;

-- Questions
-- 1. Find the top 10 best-value products based on the discount percentage.
SELECT DISTINCT name, mrp, discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;


-- 2.What are the products with high MRP but out of stock
SELECT DISTINCT name, mrp 
from zepto
WHERE outOfStock = TRUE and mrp > 300
ORDER BY mrp DESC;


-- 3. Calculate Estimated Revenue for each category
SELECT category,
SUM(discountedSellingPrice * availableQuantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue;


-- 4. Find all products where mrp is greater than $500 and discount less than 10%
SELECT DISTINCT name, mrp, discountPercent
from zepto
WHERE mrp > 500 AND discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;


-- 5. Identify the the top 5 categories offering the highest average discount percentage.
SELECT DISTINCT category,
ROUND(AVG(discountPercent),2) AS average_discount
FROM zepto
GROUP BY category
ORDER BY average_discount DESC
LIMIT 5;


-- 6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name, weightInGms, discountedSellingPrice,
ROUND(discountedSellingPrice/weightInGms, 2) AS price_per_gram
FROM zepto
WHERE weightInGms >= 100
ORDER BY price_per_gram;

-- 7. Group the products into categories like low, medium, bulk.
SELECT DISTINCT name, weightInGms,
CASE WHEN weightInGms < 1000 THEN 'Low'
     WHEN weightInGms < 5000 THEN 'Medium'
	 ELSE 'Bulk'
	 END AS weight_category
FROM zepto
ORDER BY weight_category DESC;

-- 8.What is the total inventory weight per category
SELECT category,
ROUND(SUM(weightInGms * availableQuantity),2) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;



