# Qafza MLOps Full Cycle : Olist Brazilian E-Commerce

## About this program

This repository documents my work through [Qafza Tech's](https://qafzatech.com/) **MLOps Full Cycle** training : a 12-week program built around a single real-world dataset, taken through the complete lifecycle a data or ML engineer actually works through: understanding the business problem, structuring raw data into a database, exploring and cleaning it, engineering features, training a model, and thinking through how it would actually run in production.

The dataset behind it is the [Olist Brazilian E-Commerce Public Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)    roughly 100,000 real orders placed between 2016 and 2018, spread across 9 related tables covering orders, customers, products, sellers, payments, reviews, and geolocation. It was chosen deliberately because it isn't one clean, ready-made spreadsheet: it looks like real company data, split across files that need to be understood, aggregated, and joined correctly before any modeling can begin.

The program is organized into four zones : **Understand**, **Data**, **Model**, and **Production** . Each one building on the work of the last. This repository grows alongside them, with one folder per task documenting not just what was built, but the reasoning behind it.

## The problem

The project centers on a single, concrete question: **using only the information available at the moment a customer places an order, can we predict whether that order will arrive after its estimated delivery date?**

It's framed as a binary classification problem — late or on time — and deliberately touches every layer of the pipeline: relational data modeling and SQL joins, careful avoidance of data leakage (delivery outcomes and reviews are only known *after* the fact, so they can inform analysis but never feed the model), and a production-minded approach to how a model like this would actually ship and get monitored.

## Tech stack

| Layer | Tools                                                                                                                             |
|:--|:----------------------------------------------------------------------------------------------------------------------------------|
| Database | PostgreSQL : both a native local install and a Dockerized instance, kept side by side to get hands-on with containerization early |
| Containerization | Docker                                                                                                                            |
| Analysis / ML | Python : pandas, SQLAlchemy, psycopg2                                                                                             |
| Environment | PyCharm (Jupyter notebooks)                                                                                                       |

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
```

`GEOLOCATION` is intentionally left off this diagram — it's a reference/lookup table rather than a related entity, for reasons explained in the Task 01 write-up.

## Repository structure

```
qafza-mlops-olist/
├── docker-compose.yml        # Spins up the PostgreSQL instance (Docker)
├── requirements.txt          # Python dependencies
├── sql/
│   └── 01_schema.sql         # Full schema: 9 tables, PK/FK relationships, indexes
├── notebooks/
│   └── 01_db_connection_test.ipynb
└── tasks/
    └── task-01-database-setup/
        └── README.md         # What was built in this stage, and why
```

Each `tasks/task-XX-.../README.md` is a short write-up of that stage of the program - the thinking behind it, not just the deliverable.

## Getting started

```bash
docker compose up -d
psql -h localhost -p 5433 -U olist -d olist_db -f sql/01_schema.sql
# then import the 9 CSVs (downloaded manually from Kaggle) via pgAdmin or psql \copy
```

Full details are in [`tasks/task-01-database-setup/README.md`](./tasks/task-01-database-setup/README.md).

## Author

**Salma Chikh Alchabab**
[GitHub](https://github.com/salmachikhalchabab) 

Built as part of the Qafza Tech MLOps Full Cycle training program (2026/2027).
