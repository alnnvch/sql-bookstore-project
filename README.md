# Bookstore Database

This is a small MySQL database for an imaginary online bookstore, built from scratch as a SQL learning project.
It stores books, customers, orders and the items in each order. It also includes queries that answer business questions about the data, e.g. who the top customers are, which books sell the best etc.


## Database Design

The database has four tables:

- **customers**: who buys (name, unique email, city)
- **books**: what is sold (title, author, price)
- **orders**: one row per order, linked to the customer who placed it
- **items_order**: the books in each order, with a quantity

`items_order` exists because one order can contain several books and one book can appear in many orders. A table in the middle keeps each fact in one place, and its primary key is the pair (`order_id`, `book_id`), so the same book can't be listed twice in one order.

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--|{ ITEMS_ORDER : contains
    BOOKS ||--o{ ITEMS_ORDER : "appears in"

    CUSTOMERS {
        int customer_id PK
        string full_name
        string email
        string city
    }
    BOOKS {
        int book_id PK
        string title
        string author
        decimal price
    }
    ORDERS {
        int order_id PK
        int customer_id FK
        date order_date
    }
    ITEMS_ORDER {
        int order_id PK, FK
        int book_id PK, FK
        int quantity
    }
```

## How to Run

Requires MySQL 8.0 or later.

1. Run `schema.sql` to create the `bookstore` database and its four tables. It drops and recreates the database, so it is safe to run again.
2. Run `data.sql` to insert the sample data (10 customers, 23 books, 15 orders, 36 order items). All data is fictional.
3. Run `queries.sql` to see the results of the nine analysis queries.

Always run the files in this order, and run `data.sql` only on a fresh database, because otherwise it will give back an error.

From the command line:

```
mysql -u root -p < schema.sql
mysql -u root -p bookstore < data.sql
mysql -u root -p bookstore < queries.sql
```
## Example Queries

All nine queries are in `queries.sql`. Three of them are shown here.

### Q4: Who are the top 3 customers by total spending?

Joins four tables (`customers`, `orders`, `items_order`, `books`) and sums price × quantity per customer.

![Top customers](screenshots/q4_top_customers.png)

Katharina Sacevic is the top customer, with 107.67 spent.

### Q5: How does revenue change by month?

Groups orders by month using `DATE_FORMAT` and sums the revenue.

![Monthly revenue](screenshots/q5_monthly_revenue.png)

September is the strongest month, with 308.61 in revenue.

### Q9: How do all customers rank by spending?

Uses a CTE to calculate each customer's total, then a window function (`RANK() OVER`) to rank them.

![Customer ranking](screenshots/q9_customers_ranking.png)

Other queries in the file cover `LEFT JOIN ... IS NULL` (books never ordered, customers who never ordered), `GROUP BY` with `HAVING`, and a subquery (books priced above the average).

## Skills Used

MySQL: database design, primary and foreign keys, joins (inner, left, self), aggregation with GROUP BY, subqueries, CTEs and window functions.

## What I Learned

After completing the project I now have a better understanding of practical use of joins, subqueries, CTEs, window functions and how exactly I can design a small database based on my interests.
