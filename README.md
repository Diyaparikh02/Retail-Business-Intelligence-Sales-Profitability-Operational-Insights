# Retail-Business-Intelligence-Sales-Profitability-Operational-Insights
Project Overview-

This project analyzes retail sales data to uncover key business insights related to revenue, profitability, customer behavior, and operational efficiency. The goal is to simulate a real-world business analysis workflow using Python for data preparation,cleaning and further EDA, SQL for analytical querying, and data visualization tools for reporting.
The project follows a structured analysis approach to identify performance drivers, detect inefficiencies, and propose actionable business strategies.

The dataset is split across 4 tables:

| Table | Description |
| `customers` | Customer details — name, segment, region, city, state |
| `products` | Product details — name, category, sub-category |
| `orders` | Transactional data — sales, quantity, discount, profit per order line |
| `shipping` | Shipping details — ship mode, cost, priority, shipping date |
Source files: `customers_updated.csv`, `products_updated.csv`, `orders_updated.csv`, `shipping_updated.csv`

Business Objectives-

The primary objectives of this project were to:
Evaluate overall sales and profit performance
Identify top-performing products and categories
Understand customer purchasing behavior
Analyze regional sales distribution
Measure the impact of discounts on profitability
Examine shipping cost efficiency
Provide data-driven business recommendations

Tools & Technologies-

Python – Data cleaning , preprocessing and further EDA
SQL (PostgreSQL) – Data analysis and querying
Power BI – Dashboard and visualization
CSV / Excel – Data storage

Analysis Overview-

1. Executive KPIs
Key performance metrics were calculated to understand overall business health:
Total Revenue
Total Profit
Profit Margin
Total Orders
Average Order Value

Insight:
The business generates strong revenue with a healthy but pressured margin. Order volume is high, indicating a repeat-purchase business model.

2. Time-Based Analysis
Sales trends were analyzed using:
Yearly revenue growth
Monthly sales patterns

Insight:
Revenue shows consistent year-over-year growth. Strong seasonal patterns appear with sales peaking in Q4 (Nov–Dec) and slowing in Q1 (Jan–Feb).

3. Product Performance
Product-level performance was analyzed through:
Category revenue and profit
Top-selling products
Loss-making products

Insight:
Technology is the most profitable category, while Furniture generates strong sales but lower margins. Some products show negative profitability due to high discounts or shipping costs.

4. Customer Analysis
Customer behavior was evaluated by:
Top revenue-generating customers
Segment performance (Consumer, Corporate, Home Office)

Insight:
The Consumer segment drives the highest volume, while Corporate customers generate higher-value orders. A small number of customers contribute a large portion of total revenue.

5. Regional Analysis
Sales performance was analyzed across regions:
West, East, Central, and South

Insight:
The West region leads in both sales and profit. Central and South regions underperform, suggesting opportunities for targeted growth strategies.

6. Discount Impact Analysis
The relationship between discounts and profitability was analyzed.

Insight:
Profit declines significantly as discounts increase. Orders with discounts above 20% frequently result in negative profit, indicating an inefficient pricing strategy.

7. Shipping Mode Analysis
Operational efficiency was analyzed through shipping methods.

Insight:
Standard Class handles most orders and is the most cost-efficient option, while Same Day and First Class shipping have significantly higher costs.

Key Business Recommendations-

Based on the analysis, the following actions are recommended:
Improve Discount Strategy – Limit discounts above 20% to prevent profit loss.
Prioritize Technology Products – Invest more in the most profitable category.
Review Loss-Making Products – Reprice or discontinue consistently unprofitable items.
Expand in Underperforming Regions – Focus growth efforts in South and Central markets.
Retain High-Value Customers – Implement loyalty programs for top customers.
Leverage Q4 Demand – Plan inventory and marketing around strong seasonal demand.
Optimize Shipping Costs – Encourage Standard Class shipping for non-urgent orders.
