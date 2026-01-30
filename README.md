# 📊 Sales Performance & Revenue Analysis

**Industry:** E-commerce / Retail  
**Tools:** Power BI, SQL, Python (Pandas), DAX

## 📌 Project Overview

This project analyzes sales, profit, pricing, discount impact, and customer distribution using the Global Superstore dataset. The goal is to identify revenue drivers, loss-making segments, pricing inefficiencies, and growth opportunities through data-driven insights.

## 🎯 Business Objectives

- Identify top-performing and loss-making products
- Analyze impact of discounts on profitability
- Understand sales and profit trends over time
- Evaluate pricing vs quantity behavior
- Analyze customer and geographic distribution
- Support data-driven pricing and sales strategies

## 📂 Dataset

**Source:** Global Superstore Dataset  
**Records:** ~51,000 rows  
**Key Fields:**

- Sales, Profit, Discount, Quantity
- Unit Price
- Category & Sub-Category
- Country, Region, Market
- Order Date, Ship Date
- Customer & Segment details

## 🛠️ Tools & Technologies Used

### 🔹 Power BI

- Dashboard creation
- DAX measures
- Interactive slicers & visuals

### 🔹 SQL

- Aggregate Functions: `SUM()`, `COUNT()`, `ROUND()`
- Window Functions: `RANK() OVER`, `PARTITION BY`
- CTEs (`WITH`) for layered analytical queries

### 🔹 Python (Pandas)

- Data exploration
- Correlation analysis
- Feature understanding

## 📁 Project Structure

```
Sales-Performance-Analysis/
│
├── data/
│   └── Superstore.csv
│      - Raw dataset used for analysis
│
├── sql/
│   └── analysis_queries.sql
│      - SQL queries for KPI, trend, and category analysis
│
├── notebooks/
│   └── sales_analysis.ipynb
│      - Data exploration
│      - Correlation analysis
│      - Pricing vs quantity insights
│
├── dashboard/
│   └── powerbi_dashboard.pbix
│      - Interactive Power BI dashboard
│
└── README.md
│   - Project documentation
```

## 📊 Key KPIs Analyzed

- Total Sales
- Total Profit
- Profit Margin
- Total Orders
- Total Customers
- Average Unit Price
- Discount Impact on Profit

## 📈 Key Analysis & Insights

### 1️⃣ Sales & Profit Overview

- Total Sales: $4.7M+
- Total Profit: $663K+
- Profit Margin: ~14%
- Sales show a consistent upward trend year-over-year

### 2️⃣ Discount Impact on Profitability

- Profit declines sharply as discount increases
- High discount bands (>30%) often result in negative profit
- Indicates margin erosion due to aggressive discounting

**📌 Business Insight:** Discount strategies should be optimized to balance volume growth and profitability.

### 3️⃣ Product Performance

- Technology category generates the highest profit
- Furniture shows lower profit margins
- Certain sub-categories consistently operate at a loss

**📌 Actionable Insight:** Focus marketing and inventory efforts on high-margin sub-categories.

### 4️⃣ Pricing vs Quantity Relationship

- Very weak correlation between unit price and quantity sold
- Lower prices do not necessarily lead to higher volume

**📌 Conclusion:** Demand is not strongly price-sensitive across most sub-categories.

### 5️⃣ Geographic & Customer Insights

- United States leads in both sales and customer count
- Revenue concentration observed in a few key countries
- Customer contribution is skewed — top customers drive significant revenue

## 📊 Power BI Dashboard Features

- KPI Cards for quick business overview
- Trend analysis (Sales by Year)
- Discount vs Profit analysis
- Category & Sub-Category performance
- Pricing vs Quantity scatter plot
- Country-level sales and customer distribution
- Interactive slicers (Category, Country, Year)

## 🧠 Business Recommendations

- Reduce excessive discounting beyond profitable thresholds
- Focus on high-margin categories and sub-categories
- Optimize pricing strategies rather than relying on discounts
- Expand operations in high-performing regions
