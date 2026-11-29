# Zepto Dataset - SQL Analysis

## About
Analysis of Zepto grocery dataset using SQL.
Dataset has 3,732 products across 7 categories.

## Files
- `zepto_v2.csv` - Clean dataset
- `data_cleaning.sql` - Data cleaning checks (1-12)
- `data_analysis.sql` - Business analysis (1-14)

## Data Cleaning
Total rows: 3,732
Rows deleted: 0

Found:
- Duplicates: 1,941 extra rows, same product in 2 categories. Kept, not errors.
- Price = 0: 1 product
- Weight = 0: 4 products
- Extra spaces: 296 rows
- Double spaces: 37 rows
- Wrong weight: 7 rows

Clean:
- No missing Category / Name / Price
- No negative stock
- No discounted price higher than MRP

Decision: Flagged issues, did not delete. Data kept as listings.

## Data Analysis - Key Findings
- Biggest category: Fruits & Vegetables
- Most expensive category: Beverages / Dairy
- Cheapest category: Fruits & Vegetables
- Highest discount: 60%+ on selected products
- Out of stock: Highest in Fruits & Vegetables
- Best value: Staples - lowest price per gram
- Most expensive per gram: Snacks / Beverages

Insight: Zepto makes money on high-margin categories like Snacks and Beverages, while Fruits & Vegetables drive volume but low price.

## Tools Used
- SQL
- GitHub
- Excel / CSV

## Author
Matome Matjie
