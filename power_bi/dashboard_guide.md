# Power BI dashboard guide
1. Import customers.csv, products.csv and orders.csv using Get Data > Text/CSV.
2. Set order_date, delivery_date and signup_date to Date; amounts to Decimal; IDs and quantity to Whole Number.
3. Create relationships: customers[customer_id] 1:* orders[customer_id]; products[product_id] 1:* orders[product_id]. Use single-direction filtering.
4. Add measures from measures.dax (confirm names match).
5. Layout:
   - KPI cards: Net Sales, Delivered Orders, AOV, Estimated Profit, Unique Customers.
   - Line chart: Net Sales by month.
   - Bar chart: Net Sales by Category.
   - Bar chart: Top 10 Products by Net Sales.
   - Bar chart/map: Net Sales by City.
   - Donut: Delivered Orders by Payment Method.
   - Bar chart: Estimated Profit by Category.
   - KPI: Average Delivery Days and Delivery Within 5 Days %.
6. Add slicers for Order Date, State, City, Category and Payment Method.
7. Format currency as ₹, percentages as %, and keep titles and colours consistent.
8. Validate Net Sales and category totals against SQL queries 1 and 3.
9. Add a note that estimated profit excludes overhead, shipping costs and taxes.
