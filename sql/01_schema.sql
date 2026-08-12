-- 1) Category translation
CREATE TABLE product_category_name_translation (
    product_category_name          TEXT PRIMARY KEY,
    product_category_name_english  TEXT
);

-- 2) Products
CREATE TABLE olist_products_dataset (
    product_id                  VARCHAR(32) PRIMARY KEY,
    product_category_name       TEXT,
    product_name_lenght         INTEGER,
    product_description_lenght  INTEGER,
    product_photos_qty          INTEGER,
    product_weight_g            INTEGER,
    product_length_cm           INTEGER,
    product_height_cm           INTEGER,
    product_width_cm            INTEGER
);

-- 3) Sellers
CREATE TABLE olist_sellers_dataset (
    seller_id                VARCHAR(32) PRIMARY KEY,
    seller_zip_code_prefix   INTEGER,
    seller_city              TEXT,
    seller_state             VARCHAR(2)
);

-- 4) Customers
CREATE TABLE olist_customers_dataset (
    customer_id                VARCHAR(32) PRIMARY KEY,
    customer_unique_id         VARCHAR(32),
    customer_zip_code_prefix   INTEGER,
    customer_city              TEXT,
    customer_state             VARCHAR(2)
);

-- 5) Geolocation (no PK — zip prefix repeats)
CREATE TABLE olist_geolocation_dataset (
    geolocation_zip_code_prefix  INTEGER,
    geolocation_lat              DOUBLE PRECISION,
    geolocation_lng              DOUBLE PRECISION,
    geolocation_city             TEXT,
    geolocation_state            VARCHAR(2)
);

-- 6) Orders
CREATE TABLE olist_orders_dataset (
    order_id                        VARCHAR(32) PRIMARY KEY,
    customer_id                     VARCHAR(32) REFERENCES olist_customers_dataset(customer_id),
    order_status                    TEXT,
    order_purchase_timestamp        TIMESTAMP,
    order_approved_at               TIMESTAMP,
    order_delivered_carrier_date    TIMESTAMP,
    order_delivered_customer_date   TIMESTAMP,
    order_estimated_delivery_date   TIMESTAMP
);

-- 7) Order items
CREATE TABLE olist_order_items_dataset (
    order_id              VARCHAR(32) REFERENCES olist_orders_dataset(order_id),
    order_item_id         INTEGER,
    product_id            VARCHAR(32) REFERENCES olist_products_dataset(product_id),
    seller_id             VARCHAR(32) REFERENCES olist_sellers_dataset(seller_id),
    shipping_limit_date   TIMESTAMP,
    price                 NUMERIC(10,2),
    freight_value         NUMERIC(10,2),
    PRIMARY KEY (order_id, order_item_id)
);

-- 8) Order payments
CREATE TABLE olist_order_payments_dataset (
    order_id              VARCHAR(32) REFERENCES olist_orders_dataset(order_id),
    payment_sequential    INTEGER,
    payment_type          TEXT,
    payment_installments  INTEGER,
    payment_value         NUMERIC(10,2),
    PRIMARY KEY (order_id, payment_sequential)
);

-- 9) Order reviews
CREATE TABLE olist_order_reviews_dataset (
    review_id                 VARCHAR(32),
    order_id                  VARCHAR(32) REFERENCES olist_orders_dataset(order_id),
    review_score              INTEGER,
    review_comment_title      TEXT,
    review_comment_message    TEXT,
    review_creation_date      TIMESTAMP,
    review_answer_timestamp   TIMESTAMP
);