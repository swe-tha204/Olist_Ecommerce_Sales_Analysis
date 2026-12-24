# **Brazilian E-Commerce Sales & Revenue Analysis**

## **Project Overview**

This project focuses on analyzing the Brazilian E-Commerce Public Dataset by Olist to understand sales performance, revenue trends, customer behavior, product performance, payment patterns, seller performance, and delivery efficiency.

The project follows an end-to-end Data Analytics workflow, including data cleaning, data validation, Exploratory Data Analysis (EDA), SQL analysis, and interactive dashboard development using Power BI.

The objective is to transform raw e-commerce data into meaningful business insights that can support data-driven decision-making.

## **Project Objectives**

* Analyze overall e-commerce sales and revenue performance.  
* Identify monthly and yearly order trends.  
* Understand product and category-level performance.  
* Analyze customer distribution and purchasing patterns.  
* Examine payment methods and customer review ratings.  
* Evaluate seller performance and geographical distribution.  
* Analyze delivery performance and identify delivery delays.  
* Build interactive Power BI dashboards to communicate insights.

## **Tools & Technologies Used**

| Tool / Technology | Purpose |
| :---- | :---- |
| Python | Data cleaning, validation, and analysis |
| Jupyter Notebook | Python development and documentation |
| Pandas & NumPy | Data manipulation and processing |
| Matplotlib & Seaborn | Exploratory data visualization |
| MySQL | SQL-based data analysis |
| MySQL Workbench | SQL query development |
| Power BI | Interactive dashboard development |
| Microsoft Excel | Basic data inspection and validation |

## **Dataset Information**

**Dataset:** Brazilian E-Commerce Public Dataset by Olist

**Source:** Kaggle

[View the Olist Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The dataset contains information about Brazilian e-commerce transactions, including:

* Orders  
* Order Items  
* Products  
* Sellers  
* Customers  
* Payments  
* Reviews  
* Geolocation  
* Product Category Translation

The dataset covers e-commerce activity from 2016 to 2018\.

## 

## 

## 

## 

## 

## **Project Workflow**

### **1\. Data Collection**

* Collected the original Olist datasets from Kaggle.  
* Stored the raw datasets separately to preserve the original data.  
* Inspected the structure and columns of each dataset.

### **2\. Data Cleaning & Validation**

Used Python and Pandas to perform data cleaning and validation.

Key activities included:

* Handling missing values.  
* Identifying and checking duplicate records.  
* Validating data types.  
* Checking date and timestamp consistency.  
* Identifying invalid and unusual values.  
* Standardizing product category information.  
* Performing dataset-specific validation checks.  
* Saving the cleaned datasets as CSV files.

### **3\. Exploratory Data Analysis (EDA)**

Performed EDA using Python to understand the underlying business patterns.

Analysis included:

* Order and sales trends.  
* Revenue and payment analysis.  
* Product and category performance.  
* Customer and seller distribution.  
* Review score analysis.  
* Delivery performance.  
* Geographical distribution.  
* Product dimensions and weight analysis.

Created and saved visualizations to communicate important findings.

### **4\. SQL Analysis**

Used MySQL Workbench to perform structured SQL analysis.

SQL concepts and techniques included:

* SELECT and DISTINCT  
* WHERE and ORDER BY  
* GROUP BY and HAVING  
* Aggregate functions  
* INNER JOIN and LEFT JOIN  
* Subqueries  
* CASE statements  
* Date functions  
* Data validation queries  
* Revenue and performance analysis

SQL scripts are included in the project for reference. The recreated scripts should be validated against the database before being used to reproduce individual query results.

### **5\. Power BI Dashboard Development**

Developed an interactive Power BI dashboard consisting of four pages.

**Dashboard Pages**

1. Executive Overview  
2. Sales & Product Analysis  
3. Customer & Payment Analysis  
4. Geographical & Delivery Analysis

The dashboards include KPI cards, charts, and business performance indicators to present the analysis clearly.

## **Key Business Findings**

### **Sales & Revenue**

* Total product revenue: **R\$13,591,643.70**  
* Delivered product revenue: **R\$13,221,498.11**  
* Total freight value: **R\$2,251,909.54**  
* Total payment value: **R\$16,008,872.12**  
* Average order value (delivered orders): **R\$137.04**

### **Order Performance**

* Total orders: **99,441**  
* Delivered orders: **96,478**  
* Delivered order rate: **97.02%**  
* Highest order volume was recorded in **November 2017**, with 7,544 orders.

### **Customer Analysis**

* Total unique customers: **96,096**  
* São Paulo accounted for approximately **41.98%** of customer records.  
* Rio de Janeiro and Minas Gerais were also among the leading customer states.

### **Payment Analysis**

* Credit card represented **78.34%** of payment value.  
* Boleto represented **17.92%**.  
* Voucher represented **2.37%**.  
* Debit card represented **1.36%**.

### **Product Analysis**

The leading product categories by product count included:

* Bed, Bath & Table: 3,029 products  
* Sports & Leisure: 2,867 products  
* Furniture & Decor: 2,657 products

### **Delivery Performance**

Among 96,470 eligible delivered orders:

* Early deliveries: **91.89%**  
* Delayed deliveries: **6.77%**  
* On-time deliveries: **1.34%**  
* Average delivery time: **12.56 days**

*Note: Delivery performance percentages are calculated using eligible delivered orders with the required delivery dates.*

## 

## 

## 

## 

## **Project Folder Structure**

```
Ecommerce_Sales_Analysis/
│
├── raw_dataset/
│
├── cleaned_dataset/
│
├── Python_Notebooks/
│   ├── Data_Cleaning/
│   └── EDA/
│
├── SQL/
│   ├── 03_Order_Analysis.sql
│   ├── 04_Order_Items_Analysis.sql
│   ├── 05_Product_Analysis.sql
│   ├── 06_Seller_Analysis.sql
│   ├── 07_Customer_Analysis.sql
│   ├── 08_Payment_Analysis.sql
│   ├── 09_Review_Analysis.sql
│   ├── 10_Geolocation_Analysis.sql
│   └── 11_Product_Category_Translation_Analysis.sql
│
├── PowerBI/
│   ├── Ecommerce_Sales_Analysis.pbix
│   └── Dashboard_Screenshots/
│
├── visualizations/
│   ├── EDA_Charts/
│   └── Exported_Dashboard/
│
├── reports/
│   ├── Data_Cleaning_and_Validation_Report.docx
│   ├── SQL_Analysis_Findings.docx
│   └── Final_Project_Report.docx
│
└── README.md
```

*Folder names are illustrative; adjust them to match the exact names in your local project.*

## **Business Insights & Conclusion**

The analysis highlights strong overall order activity and a high delivered order rate across the dataset.

Credit cards were the dominant payment method, while São Paulo contributed the largest share of customers and sellers.

The delivery analysis showed that most eligible orders arrived earlier than the estimated delivery date. However, delayed deliveries remain an area for operational improvement.

The project demonstrates how raw e-commerce data can be transformed into structured datasets, analytical findings, and interactive dashboards using Python, SQL, and Power BI.

## **Project Deliverables**

* Raw datasets  
* Cleaned CSV datasets  
* Python notebooks for data cleaning and EDA  
* EDA visualizations  
* SQL analysis scripts  
* SQL analysis findings report  
* Power BI dashboard  
* Dashboard screenshots and PDF export  
* Final project report

## **Author**

**Data Analytics Portfolio Project**

**Domain:** E-Commerce Analytics

**Tools:** Python \| SQL \| MySQL \| Power BI \| Excel \| **Generative AI:** (AI-assisted coding, SQL development, troubleshooting and documentation). 

