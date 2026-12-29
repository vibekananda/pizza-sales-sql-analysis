# 🍕 Pizza Sales SQL Analysis

## 📌 Project Overview

This project focuses on analysing pizza sales data using **MySQL** to identify sales trends, evaluate product performance, understand customer ordering patterns and generate meaningful business insights.

The analysis uses relational database tables and SQL queries to answer business questions related to orders, revenue, pizza categories, product popularity and sales performance.

## 🎯 Business Objectives

- Calculate total orders and overall revenue.
- Identify the highest-priced pizza.
- Analyse the most popular pizza sizes.
- Identify the best-selling pizza types.
- Evaluate category-wise pizza sales.
- Understand hourly and daily order patterns.
- Calculate revenue contribution by pizza category.
- Analyse cumulative revenue over time.
- Rank top-performing pizza types within each category.

## 📂 Dataset Description

The project uses four CSV datasets:

| Dataset | Description |
|---|---|
| orders.csv | Contains order IDs, order dates and order times. |
| order_details.csv | Contains order details, pizza IDs and quantities. |
| pizzas.csv | Contains pizza IDs, sizes, prices and pizza type IDs. |
| pizza_types.csv | Contains pizza names, categories and ingredients. |

## 🗄️ Database Structure

The analysis uses four relational tables:

1. **orders** – Stores order information.
2. **order_details** – Stores individual pizza order details.
3. **pizzas** – Stores pizza size and pricing information.
4. **pizza_types** – Stores pizza names and category information.

**Relationship between tables:**

```text
orders
   |
   | order_id
   |
order_details
   |
   | pizza_id
   |
pizzas
   |
   | pizza_type_id
   |
pizza_types
```

## 🛠️ Tools & Technologies

- MySQL
- MySQL Workbench
- SQL
- GitHub

## 💻 SQL Concepts Used

The following SQL concepts were applied throughout the analysis:

- SELECT, WHERE and ORDER BY
- Aggregate Functions
- GROUP BY and HAVING
- INNER JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- RANK()
- Date and Time Functions
- Mathematical Calculations
- Data Aggregation

## 📊 Business Questions & SQL Analysis

The project addresses 13 business questions:

### Basic Analysis

1. Retrieve the total number of orders placed.
2. Calculate the total revenue generated from pizza sales.
3. Identify the highest-priced pizza.
4. Identify the most common pizza size ordered.
5. List the top 5 most ordered pizza types along with their quantities.

### Intermediate Analysis

6. Find the total quantity of each pizza category ordered.
7. Determine the distribution of orders by hour of the day.
8. Find the category-wise distribution of pizza types.
9. Calculate the average number of pizzas ordered per day.

### Advanced Analysis

10. Identify the highest revenue-generating pizza types.
11. Calculate the percentage contribution of each pizza category to total revenue.
12. Analyse cumulative revenue generated over time.
13. Determine the top 3 most ordered pizza types based on revenue within each pizza category.

## 📈 Key Business Insights

Based on the analysis and project presentation:

- **Total Orders:** 21,350 orders were placed.
- **Total Pizzas Sold:** 49,574 pizzas were sold.
- **Total Revenue:** Approximately $817,860.05 was generated.
- **Popular Pizza Size:** Large pizzas led the sales mix with 18,956 pizzas sold.
- **Highest-Priced Pizza:** The Greek Pizza XXL was priced at $35.95.
- **Category Performance:** Classic was the largest category, contributing approximately 30.03% of category sales.
- **Daily Sales:** Average pizza sales were approximately 138.47 pizzas per active selling day.
- **Revenue Analysis:** Revenue rankings differ from quantity rankings because pizza prices vary.

## 💡 Business Recommendations

1. Maintain sufficient inventory of popular pizza sizes to meet customer demand.
2. Focus promotional campaigns on high-performing pizza categories.
3. Promote premium pizzas to improve overall revenue.
4. Optimise staffing based on hourly ordering patterns.
5. Monitor cumulative revenue to understand business growth.
6. Evaluate product performance to identify opportunities for improving sales.

## 📁 Project Structure

```text
pizza-sales-sql-analysis/
│
├── dataset/
│   ├── orders.csv
│   ├── order_details.csv
│   ├── pizzas.csv
│   └── pizza_types.csv
│
├── sql/
│   └── pizza_sales_analysis.sql
│
├── presentation/
│   └── Pizza-Sales-SQL-Analysis.pptx
│
└── README.md
```

## 🚀 How to Run This Project

1. Download or clone this repository.
2. Open MySQL Workbench.
3. Create a database for the pizza sales analysis.
4. Import the four CSV datasets into their respective tables.
5. Open the SQL analysis file.
6. Execute the SQL queries in MySQL Workbench.
7. Review the results to understand pizza sales performance.

## 👨‍💻 Author

**Vibekananda Nayak**

Aspiring Data Analyst

**Technical Skills:** SQL | MySQL | Python | Excel | Power BI

**GitHub:** [Add your GitHub profile URL here]

---

⭐ If you find this project useful, feel free to explore the SQL queries and business analysis.
