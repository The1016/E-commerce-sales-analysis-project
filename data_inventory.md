# Data Inventory

## 1. olist_orders_dataset.csv
- Purpose: Core order-level table. Use this as the central table for linking most of the other datasets.
- Expected primary key: order_id
- Possible foreign keys: customer_id
- Important columns: order_id, customer_id, order_status, order_purchase_timestamp, order_approved_at, order_delivered_carrier_date, order_delivered_customer_date, order_estimated_delivery_date
- Date columns: order_purchase_timestamp, order_approved_at, order_delivered_carrier_date, order_delivered_customer_date, order_estimated_delivery_date
- Numeric columns: none obvious at first glance
- Text columns: order_id, customer_id, order_status
- Missing value concerns: delivery-related dates may be missing for orders not yet delivered, cancelled, or unavailable
- Notes: This is the main table for time analysis, delivery analysis, and order-status analysis.

## 2. olist_order_items_dataset.csv
- Purpose: Contains item-level details for each order. One order can have multiple rows here.
- Expected primary key: likely a composite key such as (order_id, order_item_id)
- Possible foreign keys: order_id, product_id, seller_id
- Important columns: order_id, order_item_id, product_id, seller_id, shipping_limit_date, price, freight_value
- Date columns: shipping_limit_date
- Numeric columns: order_item_id, price, freight_value
- Text columns: order_id, product_id, seller_id
- Missing value concerns: likely fewer missing values, but should still be checked carefully
- Notes: Use this table for revenue calculations, freight analysis, and product/seller joins. Since one order can contain multiple items, do not expect order_id to be unique here.

## 3. olist_products_dataset.csv
- Purpose: Contains product-level information for items sold on the platform.
- Expected primary key: product_id
- Possible foreign keys: product_category_name
- Important columns: product_id, product_category_name, product_name_lenght, product_description_lenght, product_photos_qty, product_weight_g, product_length_cm, product_height_cm, product_width_cm
- Date columns: none obvious
- Numeric columns: product_name_lenght, product_description_lenght, product_photos_qty, product_weight_g, product_length_cm, product_height_cm, product_width_cm
- Text columns: product_id, product_category_name
- Missing value concerns: product category and product attribute fields may contain nulls
- Notes: Use this table for product-category analysis, product characteristics, and later feature engineering.

## 4. olist_customers_dataset.csv
- Purpose: Contains customer and location information.
- Expected primary key: customer_id
- Possible foreign keys: customer_unique_id may help identify the same person across multiple orders
- Important columns: customer_id, customer_unique_id, customer_zip_code_prefix, customer_city, customer_state
- Date columns: none obvious
- Numeric columns: customer_zip_code_prefix
- Text columns: customer_id, customer_unique_id, customer_city, customer_state
- Missing value concerns: likely low missingness, but city/state spelling and standardization may matter later
- Notes: Important for geographic analysis. Each order is tied to a customer_id, while customer_unique_id can help identify repeat purchasers across different orders.

## 5. olist_order_payments_dataset.csv
- Purpose: Contains payment information for each order.
- Expected primary key: likely not a single-column key; an order may appear multiple times if payment was split
- Possible foreign keys: order_id
- Important columns: order_id, payment_sequential, payment_type, payment_installments, payment_value
- Date columns: none obvious
- Numeric columns: payment_sequential, payment_installments, payment_value
- Text columns: order_id, payment_type
- Missing value concerns: usually limited, but still verify
- Notes: Use for payment-method mix, installment behavior, and total payment analysis. Do not assume one row per order.

## 6. olist_order_reviews_dataset.csv
- Purpose: Contains customer review information for orders.
- Expected primary key: review_id may be unique, but verify
- Possible foreign keys: order_id
- Important columns: review_id, order_id, review_score, review_comment_title, review_comment_message, review_creation_date, review_answer_timestamp
- Date columns: review_creation_date, review_answer_timestamp
- Numeric columns: review_score
- Text columns: review_id, order_id, review_comment_title, review_comment_message
- Missing value concerns: review comments are often missing because many customers leave only a score and no text
- Notes: Use for satisfaction analysis. This table is especially useful when comparing review score with delivery performance or category performance.

## 7. olist_sellers_dataset.csv
- Purpose: Contains information about sellers fulfilling orders.
- Expected primary key: seller_id
- Possible foreign keys: seller_zip_code_prefix
- Important columns: seller_id, seller_zip_code_prefix, seller_city, seller_state
- Date columns: none obvious
- Numeric columns: seller_zip_code_prefix
- Text columns: seller_id, seller_city, seller_state
- Missing value concerns: likely limited, but city/state consistency should be checked
- Notes: Use for seller geography, seller contribution, and connecting seller location to delivery or logistics analysis.

## 8. olist_geolocation_dataset.csv
- Purpose: Contains Brazilian zip-code-based geolocation data with latitude and longitude.
- Expected primary key: probably no strict single-column primary key; repeated zip prefixes may exist
- Possible foreign keys: geolocation_zip_code_prefix
- Important columns: geolocation_zip_code_prefix, geolocation_lat, geolocation_lng, geolocation_city, geolocation_state
- Date columns: none
- Numeric columns: geolocation_zip_code_prefix, geolocation_lat, geolocation_lng
- Text columns: geolocation_city, geolocation_state
- Missing value concerns: duplicates and repeated zip prefixes are more important here than nulls
- Notes: Use for mapping and location enrichment. This file may need extra cleaning because the same zip code prefix can appear multiple times.

## 9. product_category_name_translation.csv
- Purpose: Maps Portuguese product category names to English.
- Expected primary key: product_category_name
- Possible foreign keys: product_category_name
- Important columns: product_category_name, product_category_name_english
- Date columns: none
- Numeric columns: none
- Text columns: product_category_name, product_category_name_english
- Missing value concerns: check for untranslated or unmatched categories
- Notes: Use this to make your final analysis and dashboard easier to read in English.

## Initial Relationship Map
- customers.customer_id -> orders.customer_id
- orders.order_id -> order_items.order_id
- orders.order_id -> payments.order_id
- orders.order_id -> reviews.order_id
- order_items.product_id -> products.product_id
- order_items.seller_id -> sellers.seller_id
- products.product_category_name -> category_translation.product_category_name
- customers.customer_zip_code_prefix can be compared with geolocation.geolocation_zip_code_prefix
- sellers.seller_zip_code_prefix can be compared with geolocation.geolocation_zip_code_prefix