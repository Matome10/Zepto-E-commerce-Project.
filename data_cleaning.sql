-- 1. Total rows
SELECT COUNT(*) FROM zepto;

-- 2. Duplicates check - same product, weight, price
SELECT productName, weightInGms, MRP, COUNT(*) as cnt
FROM zepto
GROUP BY productName, weightInGms, MRP
HAVING COUNT(*) > 1;

-- 3. Price = 0
SELECT * FROM zepto WHERE discountedSellingPrice = 0 OR MRP = 0;

-- 4. Weight = 0
SELECT * FROM zepto WHERE weightInGms = 0;

-- 5. Names with extra spaces
SELECT productName FROM zepto WHERE productName != TRIM(productName);

-- 6. Names with double spaces
SELECT productName FROM zepto WHERE productName LIKE '%  %';

-- 7. Trim spaces - clean version
SELECT TRIM(productName) AS clean_name FROM zepto;

-- 8. Weight looks wrong - e.g. Diapers weight 24
SELECT * FROM zepto WHERE weightInGms < 10 AND category = 'Diapers';

-- 9. Discounted price > MRP - should be 0
SELECT * FROM zepto WHERE discountedSellingPrice > MRP;

-- 10. Stock < 0 - should be 0
SELECT * FROM zepto WHERE availableQuantity < 0;

-- 11. Missing values - should be 0
SELECT * FROM zepto WHERE category IS NULL OR productName IS NULL OR MRP IS NULL;

-- 12. Category spelling check
SELECT DISTINCT category FROM zepto;
