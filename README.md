🚗 Mobile Mechanic Operations Performance Analysis  
A Data Analytics Project by Jason Summers

This project analyzes profitability, customer retention, service mix, and mobile travel cost impact for a single-technician mobile mechanic business operating in Maricopa County, AZ.

It simulates real-world **Operations & Business Analytics** for a small service-based company and mirrors the type of decision-support analysis used in:
- Operations Analytics  
- Revenue & Profitability Optimization  
- Service Business Intelligence  
- Retention & Customer Lifetime Value Analysis  

This is a **portfolio-grade, end-to-end analytics project** built using:

- Excel (validation, pivots, KPIs)
- SQL (PostgreSQL) (metric design, aggregation, business logic)
- Python (Pandas, exploratory analysis, visualization)
- Tableau (executive-level dashboard)

📊 Live Tableau Dashboard  
🔗 View the interactive executive dashboard here:  
[Mobile Mechanic Operations Dashboard – Tableau Public](https://public.tableau.com/app/profile/jason.summers2480/viz/MobileMechanicOperationsAnalysis/MobileMechanicOperationsDashboard?publish=yes)


---

## 📁 Repository Structure

```
mobile-mechanic-ops-analysis/
│
├── data/
│ ├── mm_customers_v2.csv
│ ├── mm_repair_orders_v2.csv
│ └── mm_services_reference.csv
|
├── sql/
│ └── analysis_queries.sql
│
├── python/
│ └── analysis.ipynb
│
├── tableau/
│ └── mobile_mechanic_ops_dashboard.twbx
│
└── README.md

```


---

## 🎯 Project Overview

This project analyzes a **12-month operational dataset (320 repair orders)** for a mobile mechanic business with the goals of:

- Identifying the **most profitable services**
- Measuring the impact of **repeat customers**
- Evaluating how **mobile travel distance affects profit**
- Tracking **monthly revenue, profit, and demand trends**
- Supporting **pricing and retention strategy decisions**

---

## 🧹 Data Cleaning & Preparation

### Excel
- Converted raw CSV files into structured tables
- Standardized:
  - Service names
  - Vehicle attributes
  - Customer identifiers
- Verified:
  - Labor revenue calculations
  - Parts markup logic
  - Travel cost formulas
- Built validation pivot tables for:
  - Service frequency
  - Monthly demand
  - Profit distribution

---

### SQL (PostgreSQL)
- Created structured schemas in pgAdmin
- Imported all CSV datasets
- Built analytical queries for:
  - Monthly revenue & profit trends
  - Top services by total profit
  - Profit margin by service type
  - Customer retention analysis
  - Travel distance efficiency modeling
- Designed repeatable KPI queries and business logic

---

## 🐍 Python Analysis

Python was used to:
- Validate SQL and Excel calculations
- Perform Exploratory Data Analysis (EDA)
- Generate summary statistics
- Confirm:
  - Distribution of labor hours
  - Profit margin variability
  - Travel cost impact trends
- Visualize:
  - Profit distributions
  - Travel vs profit relationships
  - Monthly performance consistency

Tools used:
- Pandas
- Matplotlib

---

## 📊 Tableau Executive Dashboard
🔗 Live Dashboard: [View on Tableau Public](https://public.tableau.com/app/profile/jason.summers2480/viz/MobileMechanicOperationsAnalysis/MobileMechanicOperationsDashboard?publish=yes)


The Tableau dashboard provides an executive-level operational snapshot including:

### KPI Summary
- Total Annual Profit
- Total Repair Orders
- Average Profit per RO
- High-Margin Core Services
- Repeat Customer Revenue Impact

### Visuals
- Monthly Revenue & Profit Trend
- Service-Level Profit Ranking
- Top Customers by Total Profit
- Profit by Customer Type
- Customer Volume by Type
- Travel Distance vs Profit (Scatter)
- Average Profit by Distance Band

The dashboard enables operational strategy decisions in a single view.

---

## 🚀 Key Insights

- **Total Annual Profit:** ~$76,500  
- **Total Repair Orders:** 320  
- **Avg Profit per Repair Order:** ~$239  
- **Highest Margin Work:** Diagnostics & A/C Compressor Replacement  
- **Repeat Customers Drive the Majority of Profit**
- **Longer-distance jobs (11–15 miles)** show the highest average profit due to larger repair scope  
- **Mid-range travel (6–10 miles)** shows the weakest margin efficiency  
- **Premium vehicle brands did not consistently outperform standard brands in average profit**

---

## 🧠 Skills Demonstrated

### Technical Analytics Skills
- Data cleaning & validation
- SQL aggregations & KPI logic
- Exploratory Data Analysis (EDA)
- Dashboard design & visual storytelling
- Multi-tool workflow integration

### Business & Operations Skills
- Profitability modeling
- Service mix optimization
- Retention revenue analysis
- Mobile operational efficiency evaluation
- Cost vs revenue tradeoff analysis
- Executive decision support

---

## 📌 About This Project

This project reflects my background in:
- Automotive diagnostics & repair operations
- Service efficiency analysis
- Cost control & labor optimization
- Operational performance reporting

It was built specifically to support my transition into:
- Operations Analyst  
- Business Data Analyst  
- Revenue Analyst  
- Fleet & Automotive Analytics roles  

---

## 👋 About Me

I’m Jason Summers — a diagnostics expert, operations leader, and aspiring data analyst.

After 20+ years solving complex automotive and operational problems, I now apply that same analytical mindset to data, turning **raw information into business decisions**.

---

## 📬 Contact

- **LinkedIn:** https://www.linkedin.com/in/jason-w-summers/
- **GitHub:** https://github.com/jwsummers  
- **Portfolio:** https://jasonwsummers.com/
