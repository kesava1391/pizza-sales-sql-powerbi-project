# 🍕 Pizza Sales Analysis (SQL + Power BI)

## 📌 Project Overview

This project analyzes pizza sales data to uncover key business insights such as revenue performance, customer ordering patterns, and product popularity.
The analysis was performed using SQL queries in Oracle Database, and the results were visualized using Power BI to build an interactive dashboard.

The objective of this project is to demonstrate a complete **Data Analyst workflow**, including data exploration, SQL-based analysis, and business intelligence visualization.

---

## 🛠 Tools & Technologies Used

* SQL
* Oracle Database
* Power BI
* Excel (Dataset Source)
* GitHub for version control and project sharing

---

## 📂 Dataset Description

The dataset contains detailed information about pizza sales transactions.

### Main Columns in the Dataset

| Column Name       | Description                                           |
| ----------------- | ----------------------------------------------------- |
| pizza_id          | Unique identifier for each pizza record               |
| order_id          | Unique identifier for each order                      |
| pizza_name_id     | Internal identifier for pizza type                    |
| quantity          | Number of pizzas ordered                              |
| order_date        | Date when the order was placed                        |
| order_time        | Time when the order was placed                        |
| unit_price        | Price of a single pizza                               |
| total_price       | Total price for the order item                        |
| pizza_size        | Size of the pizza (S, M, L, etc.)                     |
| pizza_category    | Category of pizza (Classic, Veggie, Chicken, Supreme) |
| pizza_ingredients | Ingredients used in the pizza                         |
| pizza_name        | Name of the pizza                                     |

---

## 📊 Key Business Questions Solved Using SQL

The following analytical questions were answered using SQL queries:

1. What is the total revenue generated from pizza sales?
2. What is the average order value?
3. How many pizzas were sold in total?
4. What is the total number of orders placed?
5. What is the average number of pizzas per order?
6. What is the daily trend of orders?
7. What is the monthly trend of orders?
8. What percentage of total revenue comes from each pizza category?
9. What percentage of revenue comes from each pizza category in January?
10. What is the revenue contribution by pizza size?
11. What is the revenue contribution by pizza size in the first quarter?
12. What are the top 5 best-selling pizzas based on revenue?
13. What are the bottom 5 least-selling pizzas based on revenue?

These queries help understand **customer behavior, product demand, and revenue distribution**.

---

## 📈 Power BI Dashboard

An interactive Power BI dashboard was created to visualize key insights such as:

* Total Revenue
* Total Orders
* Total Pizzas Sold
* Average Order Value
* Average Pizzas per Order
* Sales by Pizza Category
* Sales by Pizza Size
* Daily Order Trend
* Monthly Order Trend


The dashboard allows users to quickly explore sales performance and identify trends.

---

## 🗂 Project Structure

pizza-sales-analysis
│
├── dataset/
│   └── pizza_sales.xlsx
│
├── sql/
│   ├── database_schema.sql
│   └── analysis_queries.sql
│
├── powerbi/
│   └── pizza_sales_dashboard.pbix
│
├── images/
│   └── dashboard.png
│
└── README.md

---

## 🚀 How to Use This Project

1. Import the dataset into Oracle Database.
2. Run the SQL script to create the pizza_sales table.
3. Execute the analysis_queries.sql file to perform the data analysis.
4. Open the Power BI (.pbix) file to view the dashboard and insights.

---

## 📷 Dashboard Preview

![Dashboard](Dashboard.png)
This dashboard shows revenue trends, pizza category performance, and order patterns.

## 🎯 Key Insights

Some important insights from the analysis include:

* Certain pizza categories generate higher revenue than others.
* Large-sized pizzas contribute significantly to total sales.
* Customer orders show clear trends across days and months.
* A small group of pizzas accounts for a large portion of total revenue.

---

## 📌 Conclusion

This project demonstrates how SQL and Power BI can be combined to transform raw sales data into meaningful business insights. It highlights the importance of data analysis in understanding customer behavior and improving business decisions.

---

## 👤 Author

Kesava Reddy

Aspiring Data Analyst passionate about SQL, Data Analysis, and Business Intelligence.

---

## ⭐ If you found this project useful

Feel free to give this repository a star on GitHub.
