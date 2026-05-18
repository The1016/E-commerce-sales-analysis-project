
CREATE TABLE orders_master (
    order_id TEXT,
    customer_id TEXT,
    order_status TEXT,
    order_purchase_timestamp TEXT,
    order_delivered_customer_date TEXT,
    order_estimated_delivery_date TEXT,
    delivery_days REAL,
    is_late_delivery BOOLEAN,
    customer_unique_id TEXT,
    customer_city TEXT,
    customer_state TEXT,
    total_items INTEGER,
    total_product_value REAL,
    total_freight_value REAL,
    total_order_value REAL,
    payment_records INTEGER,
    total_payment_value REAL,
    total_installments INTEGER,
    main_payment_type TEXT,
    avg_review_score REAL,
    review_count INTEGER,
    has_any_review_comment BOOLEAN,
    purchase_year INTEGER,
    purchase_month INTEGER,
    purchase_month_name TEXT,
    purchase_year_month TEXT,
    is_delivered BOOLEAN,
    review_bucket TEXT
);

-- Item-level table
CREATE TABLE order_items (
    order_id TEXT,
    order_item_id INTEGER,
    product_id TEXT,
    seller_id TEXT,
    shipping_limit_date TEXT,
    price REAL,
    freight_value REAL,
    item_total_value REAL
);

-- Product table
CREATE TABLE products (
    product_id TEXT,
    product_category_name TEXT,
    product_category_name_english TEXT
	
);