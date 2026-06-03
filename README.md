# E-commerce Revenue, Delivery, and Customer Satisfaction Analysis

## Project Overview
This project analyzes a multi-table e-commerce dataset to understand sales performance, customer behavior, delivery operations, and customer satisfaction. The goal is to identify business opportunities and operational problems that affect revenue and review outcomes.

## Business Objective
The objective of this project is to analyze e-commerce performance across product categories, customer regions, payment behavior, delivery reliability, and customer reviews in order to generate practical business recommendations.

## Dataset
The dataset includes multiple related tables covering:
- orders
- order items
- products
- customers
- payments
- reviews
- sellers
- geolocation
- product category translation

## KPI Definitions
- Total Revenue
- Total Orders
- Average Order Value
- Monthly Revenue
- Revenue by Product Category
- Average Review Score
- Average Delivery Time
- Late Delivery Rate
- Orders by State
- Payment Method Mix

## Business Questions
1. Which product categories generate the most revenue?
2. Which categories generate many orders but lower revenue?
3. Which states have the most orders and revenue?
4. Which states have the slowest delivery performance?
5. Does late delivery reduce review score?
6. Which payment methods are used most?
7. How does revenue change month by month?
8. Which categories have strong sales but weak customer ratings?
9. Which states should be prioritized operationally?
10. What actions could improve revenue and customer satisfaction?

## SQL Analysis
In addition to the Python workflow, this project includes SQL queries to calculate key business KPIs, analyze category performance, compare state-level operations, and measure the relationship between late delivery and customer satisfaction.

SQL files included:
- `01_create_tables.sql`
- `02_kpi_queries.sql`
- `03_category_analysis.sql`
- `04_state_analysis.sql`
- `05_delivery_review_analysis.sql`

## Tools Used
- Python
- pandas
- matplotlib
- Jupyter Notebook

## Workflow
1. Downloaded and inspected raw CSV files
2. Cleaned and validated core tables
3. Converted date columns and created derived metrics
4. Built order-level and category-level summary tables
5. Created a master analysis table
6. Calculated KPIs
7. Performed business analysis and built charts
8. Generated findings and recommendations

## Key Results
- Total Revenue: 15,843,553.24
- Total Orders: 99,441
- Average Order Value: 159.33
- Average Review Score: 4.09
- Late Delivery Rate: 7.87%
- Average Delivery Time: 12.09 days

## Main Insights
- Revenue is concentrated in a relatively small set of categories.
- São Paulo is the dominant market by both order volume and revenue.
- Some high-revenue categories show weaker customer satisfaction than expected.
- Late delivery has a strong negative relationship with review score.
- Several meaningful-volume states show operational delivery problems.

## Business Recommendations
- Prioritize logistics improvement in MA, CE, BA, and RJ, where late-delivery performance is weak among meaningful-volume states.
- Monitor high-revenue categories with weaker review scores, especially bed_bath_table, computers_accessories, and furniture_decor.
- Treat late delivery as a critical customer-experience issue because it is strongly associated with much lower review scores.
- Build a state-level operational monitoring view that tracks delivered orders, revenue, delivery time, lateness, and review score together.
- Focus operational improvements first in large markets, especially São Paulo and Rio de Janeiro, because service gains there will likely have the greatest impact.


## Visual Preview


### Average Review Score: On-Time vs Late Delivery
![Average Review Score: On-Time vs Late Delivery](images/review_score_on_time_vs_late.png)

### Top 10 Product Categories by Revenue
![Top 10 Product Categories by Revenue](images/top_categories_by_revenue.png)

### Operational Priority States by Late Delivery Rate
![Operational Priority States by Late Delivery Rate](images/operational_priority_states_late_delivery.png)


## Power BI Dashboard Preview

### Executive Overview
![Executive Overview](images/powerbi_executive_overview.png)

### Category & Regional Performance
![Category & Regional Performance](images/powerbi_category_regional.png)

### Delivery & Customer Experience
![Delivery & Customer Experience](images/powerbi_delivery_experience.png)

## Project Structure
```text
ecommerce-sales-analysis/
│
├── data/
│   ├── raw/
│   └── clean/
├── notebooks/
├── sql/
├── dashboard/
├── reports/
├── images/
├── README.md
└── requirements.txt