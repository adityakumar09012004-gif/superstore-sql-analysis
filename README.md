# superstore-sql-analysis
SQL analysis of Superstore sales data - profitability, regional performance, and customer insights

# Superstore SQL Analysis

SQL-based analysis of retail sales data using Microsoft SQL Server (SSMS), focused on profitability, regional performance, and customer insights.

## Dataset
- **Source:** Sample Superstore Dataset (Kaggle)
- **Rows:** 9,994
- **Time period:** Jan 2014 – Dec 2017
- **Table:** `Orders` — order details, customer info, product category, sales, discount, and profit

## Files
- `schema.sql` — table structure (CREATE TABLE script)
- `queries.sql` — all analysis queries with business questions and comments

## Key Analyses
1. **Monthly Sales & Profit Trend** — revenue seasonality over 4 years
2. **Category & Sub-Category Profitability** — identifying loss-making product lines
3. **Top 10 Customers by Profit** (using `RANK()` window function)
4. **Region & State Performance** — profitability breakdown across the US
5. **Discount Band Analysis** — impact of discount levels on profit

## Key Insights
- **Seasonality:** Sales consistently peak in September, November, and December every year, suggesting strong holiday-season demand.
- **Loss-making sub-categories:** Tables (-8.36% margin) and Bookcases (-3.02% margin) lose money despite high sales volume — likely due to high discounting or shipping costs.
- **Regional risk:** 9 out of 49 states operate at a net loss. Texas is the largest loss contributor (-₹25,729), despite having the 3rd highest order volume — indicating pricing or discount strategy issues in that region.
- **Customer profitability ≠ sales volume:** The top profit-generating customer earned a 47% margin on comparatively modest sales, showing that revenue alone doesn't indicate profitability.
- **Discount impact:** Higher discount bands show a clear decline in average profit per order, directly explaining losses in high-discount categories like Furniture.

## Tools Used
SQL Server Management Studio (SSMS), T-SQL (window functions, CTEs, aggregate functions, CASE statements)
