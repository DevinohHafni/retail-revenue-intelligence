# Retail Revenue Intelligence Dashboard

## Overview
This project presents a comprehensive data analytics solution for an online retail business, focusing on revenue optimization, customer insights, and product performance. By leveraging transactional data, the project aims to uncover actionable insights that support strategic business decisions.

The solution integrates data processing, SQL-based analysis, and interactive visualization using Power BI to deliver a complete end-to-end analytics pipeline.

---
<img width="1261" height="716" alt="image" src="https://github.com/user-attachments/assets/a4649a84-58b0-490b-a6e1-b764b0f972fe" />


## Problem Statement
Analyze online retail transaction data to identify key drivers of revenue, understand customer purchasing behavior, evaluate product performance, and detect operational inefficiencies such as cancellations and returns.

---

## Key Metrics
- **Total Revenue:** 5.42M  
- **Total Orders:** 21K  
- **Total Customers:** 4K  

---

## Tech Stack
- **Python** – Data cleaning, preprocessing, feature engineering  
- **Pandas, NumPy** – Data manipulation  
- **PostgreSQL** – Data storage and querying  
- **SQL** – Analytical queries  
- **Power BI** – Data visualization and dashboarding  

---

## Data Processing & Feature Engineering
- Handled missing values in customer and product data  
- Created revenue feature (`Quantity × UnitPrice`)  
- Identified cancelled transactions  
- Extracted time-based features (year, month, day, hour, weekday)  
- Generated aggregated metrics for customers, products, and countries  

---

## Dashboard Highlights

### Executive Overview
- Revenue, Orders, Customers, and Average Order Value KPIs  
- Revenue trends over time  
- Geographic revenue distribution  

### Customer Insights
- Identification of high-value customers  
- Purchase frequency analysis  
- Customer contribution to total revenue  

### Product Insights
- Top-performing products by sales  
- Product demand patterns  
- Identification of high-return items  

### Time Analysis
- Revenue distribution by day of week and hour  
- Peak sales periods and seasonal trends  

---

## Key Insights
- Revenue is concentrated among a relatively small customer base, indicating high-value customer dependency  
- Thursday contributes the highest share of revenue (~22.95%), suggesting strong mid-week sales patterns  
- A small set of products dominates total sales, highlighting demand concentration  
- Certain regions (e.g., Belgium, Australia) show significantly higher activity levels  
- Cancelled transactions contribute negligible revenue but indicate potential operational inefficiencies  

---

## Business Recommendations
- Focus retention strategies on high-value customers to maintain revenue stability  
- Optimize inventory and marketing for top-performing products  
- Investigate causes of cancellations and returns to improve operational efficiency  
- Leverage peak sales days (mid-week) for targeted promotions  
- Explore growth opportunities in underperforming regions  

---

## Project Structure
