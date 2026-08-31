# RetailIQ – Retail Sales Analytics Dashboard

## 📌 Project Overview

RetailIQ is an end-to-end retail sales analytics project developed to analyze transactional retail data and generate meaningful business insights using **Python, SQL, MySQL, Power BI, and DAX**.

The project follows a complete data analytics workflow, from data understanding and cleaning to exploratory analysis, SQL-based business analysis, and interactive dashboard development.

---

## 🎯 Project Objectives

* Understand and analyze retail sales data
* Clean and prepare data for analysis
* Perform Exploratory Data Analysis (EDA)
* Analyze sales performance using SQL and MySQL
* Create meaningful KPIs and calculated fields using DAX
* Build an interactive Power BI dashboard
* Identify customer, product, and sales trends
* Generate actionable business insights and recommendations

---

## 🛠️ Tools & Technologies

* **Python**
* **Pandas**
* **NumPy**
* **Jupyter Notebook**
* **MySQL**
* **SQL**
* **Power BI**
* **DAX**

---

## 🔄 Project Workflow

```text
Raw Retail Sales Data
        ↓
Data Understanding
        ↓
Data Cleaning
        ↓
Cleaned Dataset
        ↓
Exploratory Data Analysis
        ↓
MySQL / SQL Business Analysis
        ↓
Power BI Data Connection
        ↓
DAX & Calculated Fields
        ↓
KPI Creation
        ↓
Interactive Visualizations
        ↓
RetailIQ Dashboard
        ↓
Business Insights
```

---

## 📊 Dataset

The project uses a retail sales transaction dataset containing information about:

* Customer age
* Customer ID
* Transaction date
* Gender
* Product category
* Price per unit
* Quantity
* Total transaction amount
* Transaction ID

---

## 🐍 Python Analysis

Python is used for:

* Data understanding
* Dataset structure inspection
* Data cleaning
* Missing-value analysis
* Duplicate checking
* Exploratory Data Analysis
* Revenue analysis
* Customer analysis
* Gender analysis
* Age-group analysis
* Product-category analysis
* Monthly sales analysis

---

## 🗄️ SQL / MySQL Analysis

The cleaned retail data is analyzed using MySQL.

**Database:** `retailiq_db`
**Table:** `retail_sales`

SQL analysis includes:

* Total revenue
* Total transactions
* Total units sold
* Average transaction value
* Total customers
* Revenue by product category
* Revenue by gender
* Monthly revenue
* Revenue by age group
* Units sold by category
* Average transaction value by category
* Gender and category analysis
* Top-value transactions
* Monthly category performance

---

## 📈 Power BI Dashboard

The Power BI dashboard provides an interactive view of retail sales performance.

### KPI Cards

* **Total Revenue:** ₹456,000
* **Total Transactions:** 1,000
* **Total Units Sold:** 2,514
* **Total Customers:** 1,000

### Dashboard Visualizations

* Revenue by Gender
* Revenue by Date
* Revenue by Age Group
* Revenue by Product Category
* Interactive Date Filter
* Product Category Filter
* KPI Cards

A DAX calculated column called **Age Group** is used to segment customers into:

* 18–25
* 26–35
* 36–45
* 46–55
* 56+

---

## 💡 Key Business Insights

### Product Category

**Electronics** generated the highest revenue.

* Electronics: ₹156,905
* Clothing: ₹155,580
* Beauty: ₹143,515

### Gender

Female customers generated slightly higher revenue.

* Female: ₹232,840
* Male: ₹223,160

### Monthly Performance

**May** was identified as the highest-revenue month.

### Age Group

The **46–55 age group** generated the highest revenue among the analyzed age groups, with **₹100,690**.

---

## 💼 Business Recommendations

1. Prioritize inventory planning for high-revenue product categories.
2. Use customer segmentation to develop targeted marketing strategies.
3. Plan promotional activities around high-performing sales periods.
4. Monitor average transaction value to understand customer spending behavior.
5. Consider both revenue and units sold when making inventory decisions.
6. Analyze high-value transactions to understand purchasing patterns.
7. Continue monitoring customer, product, demographic, and monthly sales trends.

---

## 📁 Project Structure

```text
RetailIQ/
│
├── Data/
│   ├── Raw/
│   └── Cleaned/
│
├── Documentation/
│   └── retailI_project_documentation.docx
│
├── PowerBI/
│   └── retailiq_dashboard1.pbix
│
├── Python/
│   ├── Data Understanding/
│   ├── Data Cleaning/
│   ├── EDA.ipynb
│   └── Analysis.py
│
└── SQL/
    ├── RetailIQ_SQL_Analysis.sql
    └── Business Insights.md
```

---

## 🎓 Skills Demonstrated

* Data Understanding
* Data Cleaning
* Exploratory Data Analysis
* Python
* Pandas
* SQL
* MySQL
* Power BI
* DAX
* Data Visualization
* Dashboard Development
* Business Analysis
* Business Insight Generation

---

## 📌 Conclusion

RetailIQ demonstrates an end-to-end retail sales analytics workflow using Python, SQL/MySQL, Power BI, and DAX.

The project transforms raw transactional data into meaningful analytical insights and an interactive dashboard that helps understand sales performance, customer segments, product categories, and sales trends.

The project demonstrates the practical application of data analysis and business intelligence techniques to support data-driven decision-making.
