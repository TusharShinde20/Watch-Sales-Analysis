# ⌚ Watch Sales Analytics Dashboard

A comprehensive Power BI dashboard designed to analyze watch sales performance across different cities, brands, customer segments, and payment methods. This project transforms raw sales data into actionable business insights through interactive visualizations and KPI tracking.

---

## 📌 Project Overview

The **Watch Sales Analytics Dashboard** helps stakeholders monitor sales performance, understand customer behavior, identify top-performing products, and make data-driven business decisions.

The dashboard provides a complete view of revenue trends, customer satisfaction, payment preferences, and regional sales distribution.

---

## 🎯 Objectives

* Analyze watch sales performance across multiple cities and brands.
* Track revenue, sales quantity, and transaction trends.
* Understand customer purchasing behavior.
* Identify top-performing watch models and brands.
* Support strategic business decision-making through data visualization.

---

## 🛠️ Tools & Technologies

* **Power BI Desktop**
* **SQL** (Data Preparation & Transformation)
* **DAX** (Data Analysis Expressions)
* **Excel / SQL Database**
* **Data Visualization Techniques**

---

## 📊 Dataset Information

The dataset contains **150 watch sales transactions** with the following attributes:

| Column          | Description                                     |
| --------------- | ----------------------------------------------- |
| Transaction ID  | Unique transaction identifier                   |
| Brand           | Watch brand (Rolex, Omega, Casio, etc.)         |
| City            | Sales location                                  |
| Customer Name   | Customer details                                |
| Customer Age    | Customer age                                    |
| Customer Rating | Rating score (0–5)                              |
| Payment Method  | UPI, Cash, Credit Card, Debit Card, Net Banking |
| Watch Model     | Product model                                   |
| Sale Date       | Date of transaction                             |
| Price Per Unit  | Unit selling price                              |
| Units Sold      | Quantity sold                                   |
| Total Amount    | Total sales value                               |

---

## 🧹 Data Cleaning & Preparation

### Data Cleaning

* Removed duplicate transaction IDs.
* Handled missing and inconsistent values.
* Validated customer ratings (0–5 scale).
* Applied customer age constraints (18+).
* Standardized city and brand names.

### SQL Transformation

* Created a structured `watch_sales` table.
* Generated calculated field for `total_amount`.
* Applied data integrity constraints.

---

## 📈 Key Performance Indicators (KPIs)

| KPI                 | Value     |
| ------------------- | --------- |
| Total Revenue       | ₹30M+     |
| Total Quantity Sold | 220 Units |
| Total Transactions  | 150       |
| Average Watch Price | ₹196.13K  |

---

## 📊 Dashboard Features

### 🌍 City-wise Sales Distribution

* Interactive map visualization.
* Highlights sales performance across India.
* Top-performing cities:

  * Delhi
  * Mumbai
  * Bangalore
  * Jaipur

### 📦 Quantity Sold by City

* Demand comparison across cities.
* Highest demand observed in Delhi.
* Lowest demand observed in Jaipur.

### ⭐ Customer Ratings Analysis

* Ratings range between 4.0 and 5.0.
* Indicates strong customer satisfaction.

### 💳 Payment Method Distribution

* UPI
* Credit Card
* Debit Card
* Cash
* Net Banking

**Insight:** UPI is the most preferred payment method.

### ⌚ Sales by Watch Model

Top-performing watch models:

* Yacht-Master
* Submariner
* Planet Ocean
* Datejust

These models generate significant revenue due to premium pricing.

### 📅 Monthly Sales Trends

* Analysis from January to May.
* Peak sales observed in January and March.
* Lower performance during February and May.

### 🏆 Brand Performance

* Rolex leads revenue generation.
* Omega performs strongly in the luxury segment.
* Casio and Timex lead volume sales in the budget segment.

---

## 🔍 Key Insights

* Luxury watch brands generate the highest revenue despite lower sales volume.
* Delhi and Mumbai are the strongest markets.
* UPI dominates customer payment preferences.
* Average customer rating exceeds 4.3, indicating high satisfaction.
* Monthly sales show seasonal fluctuations.

---

## 💡 Business Recommendations

* Increase marketing efforts for premium watches in Tier-1 cities.
* Introduce EMI and financing options for luxury watches.
* Expand budget-watch campaigns in Tier-2 cities.
* Focus inventory and promotions on top-performing models.
* Launch targeted campaigns during low-performing months.

---

## 🚀 Future Enhancements

* AI-powered sales forecasting.
* Real-time data integration.
* Customer segmentation using RFM analysis.
* Automated KPI alerts and notifications.
* Advanced predictive analytics.

---

## 📷 Dashboard Preview

> Add screenshots of your Power BI dashboard here.

```markdown
![Dashboard Screenshot](dashboard.png)
```

---

## 📌 Conclusion

This project demonstrates how Power BI can transform raw sales data into meaningful business intelligence. The dashboard provides valuable insights into customer behavior, sales trends, and product performance, enabling organizations to optimize their sales strategy and improve revenue growth.

---

### ⭐ If you found this project useful, don't forget to star the repository!
