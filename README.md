# Pizza Sales SQL Analysis 

This project consists of a comprehensive data analysis for a pizza sales business using **SQL Server**. The primary objective is to extract Key Performance Indicators (KPIs) and analyze consumer trends to optimize business operations and marketing strategies.

##  Project Structure
* `dataproject.xlsb.xlsx`: The original dataset containing the pizzeria's sales records.
* `queries.sql`: SQL Server script containing all the queries used for the analysis.

##  Key Performance Indicators (KPIs) Analyzed
The SQL script is designed to automatically calculate the following business metrics:
* **Total Revenue:** The net sum of all sales generated.
* **Average Order Value:** The average amount spent per order.
* **Total Pizzas Sold:** The cumulative quantity of pizzas sold.
* **Total Orders:** The total number of unique orders placed.
* **Average Pizzas per Order:** The average number of pizzas included in a single order.

##  Trend and Distribution Analysis
Beyond core KPIs, the queries uncover critical business patterns:
1. **Time-Based Trends:** Analysis of accumulated orders by days of the week and hourly blocks to identify peak demand periods.
2. **Market Share (PCT):** Sales percentage breakdown by **Pizza Category** and **Pizza Size**.
3. **Monthly Volume:** Specific filtering of quantities sold by category (e.g., targeted insights for February).
4. **Product Performance:** Identification of the **Top 5** best-selling pizzas (Best Sellers) and the **Bottom 5** lowest-performing items.

##  Technologies Used
* **Database:** Microsoft SQL Server (T-SQL)
* **Features & Functions:** Aggregation functions (`SUM`, `COUNT`, `AVG`), data conversion (`CAST`), date/time functions (`DATENAME`, `DATEPART`), and conditional filtering.
