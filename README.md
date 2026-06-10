# E-Commerce Database Analytics Project

A relational database and analytics project for an Amazon-style e-commerce business. The database supports customers, products, suppliers, categories, orders, and order details, then uses SQL and R to generate business insights such as customer sales, product performance, and top-selling products.

## Why this project stands out

- Normalized relational schema with primary keys, foreign keys, and data quality checks
- Complete SQL workflow: schema creation, seed data, analytics queries, and reusable views
- R database connectivity using environment variables instead of hard-coded credentials
- Recruiter-friendly documentation, screenshots, ER diagram, and reproducible setup steps
- Business analytics focus: sales by customer, category revenue, product ranking, and top products view

## Tech Stack

SQL, MySQL/MariaDB, DBeaver, R, DBI, RMariaDB, dplyr, ggplot2

## Database Design

The project uses six normalized tables:

| Table | Purpose |
|---|---|
| `prj_Customers` | Stores customer contact and profile data |
| `prj_Categories` | Groups products by business category |
| `prj_Suppliers` | Stores supplier information |
| `prj_Products` | Stores product, price, stock, category, and supplier data |
| `prj_Orders` | Stores order header information |
| `prj_OrderDetails` | Stores products and quantities within each order |

## Business Questions Answered

1. Which customers generate the highest total sales?
2. Which products produce the most revenue?
3. Which categories have the strongest sales performance?
4. What are the top three best-selling products by quantity?

## Repository Structure

```text
.
├── README.md
├── .env.example
├── .gitignore
├── sql/
│   ├── 01_schema.sql
│   ├── 02_seed_data.sql
│   ├── 03_analytics_queries.sql
│   └── 04_views.sql
├── R/
│   ├── customer_sales_analysis.R
│   └── original_query_sanitized.R
├── docs/
│   ├── project_report.docx
│   └── course_project_requirements.pdf
├── assets/
├── data/
└── dashboard/
```

## How to Run

1. Create a MySQL or MariaDB database.
2. Run `sql/01_schema.sql`.
3. Run `sql/02_seed_data.sql`.
4. Run `sql/03_analytics_queries.sql` for analysis.
5. Run `sql/04_views.sql` to create the `prj_Top3Products` view.
6. Copy `.env.example` to `.env` and fill in your own database credentials.
7. In R, run `R/customer_sales_analysis.R`.

## Featured Query

```sql
SELECT c.CustomerID, c.FirstName, c.LastName,
       ROUND(SUM(p.Price * od.Quantity), 2) AS TotalSales
FROM prj_Customers c
JOIN prj_Orders o ON c.CustomerID = o.CustomerID
JOIN prj_OrderDetails od ON o.OrderID = od.OrderID
JOIN prj_Products p ON od.ProductID = p.ProductID
GROUP BY c.CustomerID, c.FirstName, c.LastName
ORDER BY TotalSales DESC;
```

## View

```sql
CREATE OR REPLACE VIEW prj_Top3Products AS
SELECT p.ProductID, p.ProductName, SUM(od.Quantity) AS TotalQuantitySold
FROM prj_Products p
JOIN prj_OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantitySold DESC
LIMIT 3;
```

## Portfolio Summary

This project demonstrates end-to-end database development: relational modeling, SQL implementation, data population, analytical querying, R integration, and business reporting. It is designed to show practical database management and analytics skills for business intelligence and data analyst roles.
