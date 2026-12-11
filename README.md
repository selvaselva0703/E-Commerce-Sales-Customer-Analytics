# E-Commerce-Sales-Customer-Analytics
End-to-End Data Analytics Project
# 🛒 E-Commerce Sales & Customer Analytics

### End-to-End Data Analytics Project | Python • SQL • Power BI

## 📌 Project Overview

This project focuses on analysing e-commerce business performance, product sales, customer purchasing behaviour and customer retention using Python, SQL and Power BI.

The objective is to transform raw business data into meaningful insights that can help businesses understand their sales performance, identify valuable customer segments, evaluate product performance and make data-driven decisions.

The project follows an end-to-end data analytics workflow, starting with data inspection and cleaning, followed by exploratory data analysis, SQL querying, customer segmentation, cohort analysis and interactive dashboard development.

---

## 🎯 Business Objectives

- Analyse overall business performance and revenue trends.
- Identify the highest revenue-generating countries and product categories.
- Understand product performance and return-rate patterns.
- Analyse customer purchasing behaviour and membership tiers.
- Segment customers using RFM analysis.
- Evaluate customer retention using cohort analysis.
- Build an interactive Power BI dashboard to communicate business insights.
- Provide actionable business recommendations.

---

## 🛠️ Tools & Technologies

| Tool                 | Purpose                                |
| -------------------- | -------------------------------------- |
| Python               | Data inspection, cleaning and analysis |
| Pandas & NumPy       | Data manipulation and transformation   |
| Matplotlib & Seaborn | Data visualization                     |
| MySQL                | Business analysis using SQL            |
| Power BI             | Interactive dashboard development      |
| DAX                  | KPI calculations and measures          |
| Jupyter Notebook     | Python development environment         |

---

## 📂 Dataset Description

The project uses four main datasets:

| Dataset         | Records | Description                                                             |
| --------------- | ------: | ----------------------------------------------------------------------- |
| Customers       |   8,000 | Customer demographics, membership, spending and purchasing behaviour    |
| Orders          |  25,000 | Transaction-level sales, products, discounts, delivery and order status |
| Monthly Revenue |      75 | Monthly sales and revenue performance                                   |
| Product Summary |     140 | Product-level and category-level performance                            |

**Dataset coverage:** January 2020 – March 2026.

---

## 🔍 Project Workflow

### 1. Data Inspection & Cleaning – Python

Performed data inspection and validation using Pandas and NumPy.

Key activities:

- Inspected dataset dimensions, columns and data types.
- Checked missing values and duplicate records.
- Verified unique customer IDs and order IDs.
- Checked data consistency and numerical values.
- Validated order totals and delivery-related calculations.
- Prepared clean datasets for further analysis.

**Key data-quality observation:** The Orders dataset contains 15,749 missing customer ratings, representing approximately 63% of order records.

### 2. Exploratory Data Analysis (EDA) – Python

Performed exploratory analysis to identify patterns in sales, products and customer behaviour.

**Sales Analysis**

- Revenue by country.
- Sales performance by membership tier.
- Monthly and yearly revenue trends.
- Highest and lowest revenue months.

**Product Analysis**

- Category-wise revenue and order analysis.
- Top 10 and bottom 10 products by revenue.
- Product return-rate analysis.
- Average order value by category.

**Customer Analysis**

- Customer spending patterns.
- Membership tier analysis.
- Customer purchasing behaviour.
- Acquisition channel analysis.

### 3. SQL Business Analysis – MySQL

Used MySQL to answer practical business questions using:

- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- INNER JOIN
- Aggregate functions
- Common Table Expressions (CTEs)
- Window Functions
- LAG()
- DENSE_RANK()

**Key business questions answered:**

1. Which countries generate the highest revenue?
2. Which months generate the highest revenue?
3. What is the monthly revenue growth percentage?
4. What are the top 10 products by revenue?
5. Which product categories generate the highest sales?
6. Which products have the highest return rates?
7. Which membership tier generates the highest revenue?
8. Who are the top 10 customers by spending?
9. Which acquisition channel brings the most customers?
10. Which customers have placed more than 10 orders?
11. What are the top 3 products in each category by revenue?
12. Which customers have not purchased recently?

### 4. RFM Customer Segmentation – Python

Applied RFM analysis to understand customer value and purchasing behaviour.

RFM represents:

- **Recency:** How recently a customer made a purchase.
- **Frequency:** How often a customer purchases.
- **Monetary:** How much a customer spends.

Customers were scored based on their RFM values and grouped into customer segments.

Segments include:

- Champions
- Loyal Customers
- Potential Loyalists
- Regular Customers
- At Risk
- Hibernating
- Recent One-time Customers

The analysis helps identify valuable customers and customers who may need targeted re-engagement.

### 5. Customer Cohort Analysis – Python

Performed cohort analysis to understand customer retention over time.

Key activities:

- Identified customers based on their first purchase month.
- Grouped customers into monthly cohorts.
- Calculated customer retention percentages.
- Created a cohort retention matrix.
- Visualized retention patterns using a heatmap.

This analysis helps understand repeat purchasing behaviour and how customer activity changes over time.

### 6. Interactive Dashboard – Power BI

Developed a four-page interactive dashboard to present business performance and customer insights.

**Page 1 – Executive Overview**

- Total Revenue
- Total Orders
- Total Customers
- Average Order Value
- Delivered Orders
- Return Rate
- Monthly Revenue Trend
- Revenue by Country
- Order Status Distribution

**Page 2 – Sales & Product Analysis**

- Revenue by Category
- Top 10 Products by Revenue
- Monthly Sales Trend
- Orders by Category
- Return Rate by Category
- Average Discount by Category

**Page 3 – Customer Analysis**

- RFM Customer Segments
- Customer Distribution
- Customer Value Analysis
- Recency and Frequency Analysis

---

## 📊 Key Business Insights

### Overall Business Performance

- Total order value: **$3,136,404.66**
- Total orders: **25,000**
- Total customers: **8,000**
- Average order value: **$125.46**
- Overall order return rate: **8.08%**

### Sales & Product Insights

- The United States is the highest revenue-generating market.
- Electronics is the leading category, contributing approximately 36.6% of total order value.
- Portable Charger 20000mAh is the highest revenue-generating product.
- January 2026 recorded the highest monthly revenue in the available monthly data.

### Customer Insights

- Platinum members have the highest average customer-table spending.
- The At Risk segment contains 2,360 customers, representing 29.5% of the customer base.
- Champions account for 1,652 customers, representing approximately 20.7%.

### Retention Insights

- Average month-2 cohort retention is approximately 4.24%.
- Cohort analysis highlights an opportunity to improve repeat purchasing behaviour.

---

## 💡 Business Recommendations

1. **Improve Customer Retention:** Launch targeted re-engagement campaigns for At Risk customers using personalised offers and product recommendations.

2. **Focus on High-Performing Products:** Maintain stock availability for high-revenue products, especially within Electronics.

3. **Reduce Product Returns:** Investigate product quality, descriptions, packaging and delivery issues in categories with higher return rates.

4. **Improve Customer Loyalty:** Introduce loyalty benefits and personalised experiences for Champions and high-value Platinum customers.

5. **Increase Repeat Purchases:** Develop post-purchase engagement campaigns to encourage customers to make their second purchase.

6. **Optimise Marketing Strategies:** Evaluate acquisition channels based on customer quality, repeat purchases and customer value rather than customer volume alone.

---

## 📁 Project Structure

```text
E-Commerce-Analytics/
│
├── Python/
│   ├── 01_Data_Inspection.ipynb
│   ├── 02_Exploratory_Data_Analysis.ipynb
│   ├── 03_RFM_Customer_Segmentation.ipynb
│   └── 04_Customer_Cohort_Analysis.ipynb
│
├── SQL/
│   └── e_commerce_analysis.sql
│
├── PowerBI/
│   └── e_commerce_analysis_dashboard.pbix
│
├── Dashboard_Screenshots/
│
└── README.md
```

*Note: Organize your actual files into these folders before using this structure in GitHub. Add the source CSV files or a link to the dataset if you are permitted to share them.*

---

## 🚀 What I Learned

Through this project, I gained practical experience in:

- Data cleaning and validation using Python.
- Exploratory Data Analysis and data visualization.
- Writing SQL queries to solve business problems.
- Applying CTEs and window functions.
- Performing RFM customer segmentation.
- Conducting cohort retention analysis.
- Developing interactive Power BI dashboards.
- Translating analytical findings into business recommendations.

---

## 👨‍💻 Author

v.selva

Aspiring Data Analyst

**Technical Skills:** Python | SQL | Power BI | Excel | Data Analysis

---

⭐ If you find this project useful, feel free to explore the notebooks and SQL queries.

