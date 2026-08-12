# Task 01 — Get the Data Into a Database

## What this task was about

Before any analysis or modeling can happen, raw data has to live somewhere structured and queryable. This first task took the nine Olist CSV files and turned them into a proper relational database : designing a schema that reflects how the data actually relates, loading it in, and confirming, hands-on, that the relationships hold up and the problem the program is built around is understood.

## Approach

The work followed a deliberate order rather than jumping straight to code. First came reading the dataset documentation closely enough to understand how `order_id`, `customer_id`, `product_id`, and `seller_id` tie the nine tables together — which tables are independent and which depend on others. Only after that did schema design start: nine tables, created in dependency order so that foreign key constraints could resolve cleanly instead of failing on tables that don't exist yet.

Two PostgreSQL environments were set up side by side : a native local install and a Dockerized instance running on a separate port  specifically to compare the two directly and build real familiarity with containerization ahead of later stages of the program, where reproducible environments stop being optional. The same schema and data were loaded into both.

Once the data was in, the final step was verification: confirming row counts matched the source files, running joins across multiple tables to prove the relationships actually worked (not just that they were declared), and writing the first query that expresses the actual project goal : comparing estimated and actual delivery dates to see what a "late" order looks like in this data.

## Entity relationship diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDER_ITEMS : contains
    ORDERS ||--o{ PAYMENTS : "paid via"
    ORDERS ||--o{ REVIEWS : "reviewed in"
    PRODUCTS ||--o{ ORDER_ITEMS : "sold as"
    SELLERS ||--o{ ORDER_ITEMS : "sold by"
    CATEGORY_TRANSLATION ||--o{ PRODUCTS : translates

    CUSTOMERS {
        string customer_id PK
    }
    ORDERS {
        string order_id PK
        string customer_id FK
    }
    ORDER_ITEMS {
        string order_id FK
        int order_item_id PK
        string product_id FK
        string seller_id FK
    }
    PAYMENTS {
        string order_id FK
        int payment_sequential PK
    }
    REVIEWS {
        string review_id PK
        string order_id FK
    }
    PRODUCTS {
        string product_id PK
        string product_category_name FK
    }
    SELLERS {
        string seller_id PK
    }
    CATEGORY_TRANSLATION {
        string product_category_name PK
    }
```

`GEOLOCATION` is deliberately left off this diagram, for the reason explained below.

## Design decisions worth explaining

A few choices in the schema aren't the "obvious" default, and were made for specific reasons rather than convenience.

**`products` doesn't have a foreign key to `category_translation`.** The relationship between them is a translation lookup, not a structural dependency — a product is still a valid, complete record even if its English category name is missing. It's also a text-based join, which is inherently fragile: a casing or whitespace mismatch between the two source files could silently break every product insert if the relationship were enforced strictly.

**`geolocation` has no primary key at all.** A single postal code prefix maps to many latitude/longitude points in this data, and the raw file also contains genuine duplicate rows — a known quality issue in this specific dataset. Rather than force an artificial key that would reject valid rows on import, this table is treated as a standalone reference table rather than an entity with its own identity.

**`order_items` and `order_payments` use composite primary keys.** Neither has one column that's unique by itself — an order can contain several line items or be split across several payments — so the natural key combines `order_id` with a second column (`order_item_id` or `payment_sequential`).

**Two databases, not one.** Running PostgreSQL natively and in Docker side by side wasn't required, but it turned an abstract idea   "containers make environments reproducible"   into something concrete and hands-on before it becomes necessary later in the program.

## What this confirmed

Loading the same schema into two independent environments and getting matching results across both was itself a useful check . It confirmed the schema design was sound rather than accidentally dependent on one setup. Joining across `orders`, `customers`, `products`, and `sellers` produced sensible results, confirming the foreign keys reflect real relationships in the data rather than just being declared and unused. And writing the query comparing estimated versus actual delivery dates turned the project's abstract goal   "predict late deliveries"   into something visible: an actual column of 1s and 0s, computed directly from the data, that the rest of the program will build toward predicting in advance.
