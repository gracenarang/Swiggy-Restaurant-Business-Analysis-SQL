# Swiggy Restaurant Business Analysis | SQL Project

## Project Overview

This project focuses on analysing restaurant data from Swiggy using SQL to uncover meaningful business insights and understand restaurant performance across different cities, food categories, pricing segments and delivery times.

The project involves database creation, data quality checks and business analysis using SQL queries to answer 30 important business questions.

## Objectives

- Analyse restaurant distribution across different cities and areas.
- Identify top-rated and most-reviewed restaurants.
- Understand pricing patterns across cities and food categories.
- Evaluate restaurant ratings and customer engagement.
- Analyse delivery performance and identify slow-delivery trends.
- Identify value-for-money restaurants.
- Compare restaurant performance against city-wise and food-category averages.

## Dataset Information

The dataset contains restaurant-level information with the following attributes:

| Column | Description |
|---|---|
| ID | Unique restaurant identifier |
| Area | Restaurant location/area |
| City | City where the restaurant operates |
| RName | Restaurant name |
| Price | Restaurant price |
| Rating | Customer rating |
| Reviews | Number of customer reviews |
| Food_Type | Restaurant food category |
| Address | Restaurant address |
| Delivery_Time | Estimated delivery time |

**Dataset size:** 208 records and 10 columns.

## Tools & Technologies

- **MySQL** – Database creation, data validation and business analysis.
- **MySQL Workbench** – SQL query execution and database management.
- **CSV** – Dataset storage and import.

## Project Workflow

### 1. Database Creation

- Created the Swiggy_Project database.
- Designed the Restaurant table.
- Defined appropriate data types and primary key constraints.
- Imported the restaurant dataset.

### 2. Data Quality Checks

Performed SQL-based data validation to identify:

- Duplicate records and duplicate IDs.
- Missing and NULL values.
- Invalid restaurant ratings.
- Price anomalies.
- Invalid delivery times.
- Negative customer review counts.
- Blank and whitespace-only values.

### 3. Business Analysis

Developed SQL queries to answer important business questions.

**Key analytical areas:**

| Analysis Area | Business Questions |
|---|---|
| Restaurant Distribution | Restaurant count by city and area |
| Restaurant Performance | Highest-rated and most-reviewed restaurants |
| Customer Engagement | Review distribution and popularity |
| Pricing Analysis | Average prices and price segments |
| Food Categories | Popular and highly rated food categories |
| Delivery Performance | Fastest, slowest and above-average delivery times |
| Value Analysis | Best value-for-money restaurants |
| Comparative Analysis | City-wise and food-category averages |
| Ranking Analysis | Top restaurants by city and food category |

## SQL Concepts Covered

The project demonstrates the following SQL concepts:

- SELECT, WHERE, ORDER BY and LIMIT
- Aggregate Functions: COUNT(), SUM(), AVG(), MIN(), MAX()
- GROUP BY and HAVING
- CASE Statements
- Subqueries
- Common Table Expressions (CTEs)
- INNER JOIN
- Window Functions:
  - ROW_NUMBER()
  - RANK()
  - DENSE_RANK()
  - AVG() OVER()
- PARTITION BY
- Conditional Aggregation
- Data Validation and Quality Checks

## Key Business Questions

Some of the important questions explored include:

1. Which cities have the highest number of restaurants?
2. Which restaurants have the highest customer ratings?
3. Which food categories generate the highest customer engagement?
4. Which cities have the highest average restaurant prices?
5. Which restaurants offer the best value for money?
6. Which food categories have the highest average prices?
7. Which cities experience the highest percentage of slow deliveries?
8. Which restaurants have high ratings and faster-than-average delivery?
9. What are the top 3 highest-rated restaurants in each city?
10. Which restaurants offer prices below their food category average while maintaining above-average ratings?

## Repository Contents

- **Restaurant Database.sql:** Contains database creation, table structure and data quality validation queries.
- **Business Analysis.sql:** Contains 30 SQL queries covering restaurant business analysis.
- **swiggy_data.csv:** Dataset used for the project.

## Conclusion

This project demonstrates how SQL can be used to transform raw restaurant data into meaningful business insights.

Through data validation, aggregation, ranking, comparative analysis and window functions, the project explores restaurant performance, customer preferences, pricing trends and delivery efficiency.

The project strengthened my understanding of SQL and its practical application in business analysis and data-driven decision-making.

---

**Project Type:** SQL | Business Analysis | Data Analytics  
**Database:** MySQL
