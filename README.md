# Bookstore Database

A small MySQL database for an online bookstore, built from scratch as a SQL learning project.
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
