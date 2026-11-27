# ShopSphere E-Commerce SQL Analysis

**Project period:** August 2026  
**Project type:** SQL practice / exploratory analysis  
**Database:** MySQL  
**Dataset:** ShopSphere sample e-commerce dataset

## Project overview

This project explores a small e-commerce database called ShopSphere. The analysis uses SQL to examine the database structure, product catalogue, order activity, customer purchasing activity, and relationships between customers, orders, products, and order items.

The work demonstrates foundational SQL querying and relational-database skills.

## Business questions

The analysis is organised into four sections:

1. **Basic exploration** — counts of customers, products, and orders; available product categories and customer countries.
2. **Product analysis** — product counts by category, total units sold, and product unit-sales ranking.
3. **Customer analysis** — order counts by customer, customers with the highest order frequency, and customers with no orders.
4. **JOIN practice** — linking customers to orders and orders to their products, plus product-category and order-quantity queries.

The complete set of 15 SQL queries is in `ShopSphere_Analysis.sql`.

## Dataset structure

The database contains four related tables:

| Table | Purpose |
|---|---|
| `customers` | Customer identifiers, names, and countries |
| `products` | Product names, categories, and prices |
| `orders` | Order identifiers, customer links, and order dates |
| `order_items` | Products and quantities associated with each order |

Primary keys identify records in each table. Foreign keys connect orders to customers and order items to orders and products.

## Key findings

Based on the supplied dataset:

- 12 customers are listed.
- 12 products are listed.
- 15 orders are recorded.
- The product catalogue contains five categories: Accessories, Electronics, Fashion, Home & Living, and Stationery.
- Customers come from five countries: Ghana, India, Kenya, Nigeria, and South Africa.
- The order-item records contain 53 units in total.
- Notebook has the highest unit sales (12), followed by Phone Case (7).
- Nine customers have at least one order; three customers have no recorded orders.
- Aisha Bello has the highest order count, with three orders.

## Tools and SQL concepts

- MySQL
- `SELECT`, `DISTINCT`, `COUNT`, and `SUM`
- `GROUP BY` and `ORDER BY`
- `INNER JOIN` and `LEFT JOIN`
- `WHERE` and `IS NULL`
- Primary keys and foreign keys
- Aggregation and sorting

## How to run

1. Open MySQL Workbench.
2. Run `ShopSphere_Ecommerce_Dataset.sql` to create and populate the database.
3. Run `ShopSphere_Analysis.sql` to execute the analysis queries.
4. Review each result set against the question comments in the SQL file.

## Project files

- `ShopSphere_Ecommerce_Dataset.sql` — creates the database, tables, relationships, and sample records.
- `ShopSphere_Analysis.sql` — contains the 15 analysis queries.
- `Project_Insights.md` — concise findings and interpretation.

## Scope note

This is a small practice dataset. The findings describe only the records supplied for this exercise and should not be generalised to a real e-commerce business without a larger, representative dataset.
