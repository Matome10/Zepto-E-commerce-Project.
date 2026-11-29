-- 1. Total products, categories
SELECT COUNT(*) AS total_products, COUNT(DISTINCT category) AS total_categories
FROM zepto;

-- 2. Products per category
SELECT category, COUNT(*) AS product_count
FROM zepto
GROUP BY category
ORDER BY product_count DESC;

-- 3. Average price by category
SELECT category, ROUND(AVG(MRP), 2) AS avg_mrp, ROUND(AVG(discountedSellingPrice), 2) AS avg_selling_price
FROM zepto
GROUP BY category
ORDER BY avg_mrp DESC;

-- 4. Highest MRP products
SELECT productName, category, MRP, discountedSellingPrice
FROM zepto
ORDER BY MRP DESC
LIMIT 10;

-- 5. Lowest MRP products
SELECT productName, category, MRP, discountedSellingPrice
FROM zepto
ORDER BY MRP ASC
LIMIT 10;

-- 6. Average discount by category
SELECT category, ROUND(AVG(discountPercent), 2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC;

-- 7. Highest discount products
SELECT productName, category, MRP, discountedSellingPrice, discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;

-- 8. Out of stock by category
SELECT category, COUNT(*) AS out_of_stock_count
FROM zepto
WHERE outOfStock = 'TRUE'
GROUP BY category
ORDER BY out_of_stock_count DESC;

-- 9. Total stock value - by category
SELECT category, SUM(availableQuantity * discountedSellingPrice) AS stock_value
FROM zepto
GROUP BY category
ORDER BY stock_value DESC;

-- 10. Most stocked products
SELECT productName, category, availableQuantity
FROM zepto
ORDER BY availableQuantity DESC
LIMIT 10;

-- 11. Cheapest per gram - value for money
SELECT productName, category, discountedSellingPrice, weightInGms,
ROUND(discountedSellingPrice / weightInGms, 2) AS price_per_gram
FROM zepto
WHERE weightInGms > 0
ORDER BY price_per_gram ASC
LIMIT 10;

-- 12. Most expensive per gram
SELECT productName, category, discountedSellingPrice, weightInGms,
ROUND(discountedSellingPrice / weightInGms, 2) AS price_per_gram
FROM zepto
WHERE weightInGms > 0
ORDER BY price_per_gram DESC
LIMIT 10;

-- 13. Price range by category
SELECT category, MIN(MRP) AS min_price, MAX(MRP) AS max_price, ROUND(AVG(MRP), 2) AS avg_price
FROM zepto
GROUP BY category
ORDER BY avg_price DESC;

-- 14. High MRP but high discount
SELECT productName, category, MRP, discountedSellingPrice, discountPercent
FROM zepto
WHERE MRP > 500 AND discountPercent > 20
ORDER BY discountPercent DESC
LIMIT 10;
