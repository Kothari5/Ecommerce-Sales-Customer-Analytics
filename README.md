# E-Commerce Sales & Customer Analytics
End-to-end Data Analyst portfolio project using SQL, Python, Excel and Power BI.

**Dataset notice:** all records are synthetic and generated for practice; do not describe the figures as real company results.

## Business questions
- What are net sales, delivered orders, average order value and estimated profit?
- Which categories/products and cities generate the most sales?
- What share of customers place repeat orders?
- What are monthly sales trends and delivery performance?
- How do payment methods and order statuses compare?

## Quick start
1. Create a PostgreSQL database.
2. Run `sql/schema.sql`, then import the three CSVs in `data/` into matching tables.
3. Run `sql/analysis_queries.sql`.
4. Install dependencies with `pip install -r requirements.txt`.
5. Run `python python/analysis.py`.
6. Import the CSVs into Power BI and follow `power_bi/dashboard_guide.md`.

## Tables
- customers: customer_id, customer_name, city, state, signup_date
- products: product_id, product_name, category, unit_price, unit_cost
- orders: order_id, customer_id, product_id, order_date, quantity, discount_pct, sales_amount, order_status, payment_method, delivery_date

## Metric definitions
- Net Sales: sum of sales_amount for Delivered orders.
- Estimated COGS: unit_cost × quantity for Delivered orders.
- Estimated Profit: Net Sales minus Estimated COGS. Excludes overhead, shipping costs and taxes.
- AOV: Net Sales divided by delivered order count.
- Repeat customer: customer with more than one Delivered order.

## Suggested resume bullet — only after completing and validating
Built an end-to-end E-Commerce Sales & Customer Analytics project using SQL, Python and Power BI; analysed 3,500 synthetic order records, developed KPI reporting and interactive dashboards, and translated sales, customer and delivery trends into business recommendations.
