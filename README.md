# SQL Supply Chain & Finance Analytics System

## Project Overview

This project involves the design and implementation of a robust **Supply Chain and Finance Management System** using **SQL**. The system was created for **AtliQ Technologies** to serve as a centralized database for analyzing operational and financial data related to their hardware products.

The primary focus is on establishing a clear data model, populating it, and leveraging complex SQL queries to generate strategic business insights in areas like **Demand Forecasting**, **Profitability Analysis**, and **Inventory Management**.

## Key Business Objectives

The SQL database system was developed to achieve the following core objectives:

* **Financial Performance:** Analyze **sales, revenue, and profit margins** across different product categories, markets, and sales channels.
* **Demand Planning:** Monitor and evaluate **forecast accuracy** by comparing actual sales against forecasted quantities to refine future inventory planning.
* **Operational Efficiency:** Provide a comprehensive view of sales trends, costs, and discounts to aid executives in **strategic decision-making**.
* **Data Modeling:** Create a structured **star schema** using dimension and fact tables to support efficient analytical querying.

## Technical Implementation

* **Database:** SQL Server / MySQL / PostgreSQL (Specify your exact RDBMS if you have one, otherwise leave it as SQL).
* **Language:** Advanced SQL (DDL, DML, and DQL for reporting).
* **Concepts Used:**
    * **Data Modeling:** Creation of **Fact** (`fact_sales_monthly`, `fact_forecast_monthly`) and **Dimension** (`dim_customer`, `dim_product`, `dim_date`) tables.
    * **Data Analysis:** Utilized `JOIN` operations, aggregate functions (`SUM`, `AVG`), window functions, and `CASE` statements to create complex financial metrics.
    * **Key Metrics:** Calculated **Net Sales**, **Gross Margin**, and **Forecast Accuracy Percentage** to drive business insights.

## Core Analytical Insights

The project yielded several actionable insights, derived directly from the SQL queries:

1.  **Forecast Accuracy:** Developed a query to calculate the **Forecast Accuracy Percentage** and flag products as 'Under-Forecasted' or 'Accurate', identifying areas where inventory management needs improvement.
2.  **Profitability Drivers:** Identified the top-performing **products and segments** by Gross Margin to focus marketing and production efforts.
3.  **Channel Performance:** Analyzed which sales channels (e.g., Retailer, Distributor) and markets provide the highest revenue and are most cost-effective.

## Repository Contents

| File Name | Description |
| :--- | :--- |
| `Supply_Chain_Mega_Project_Using_SQL.sql` | The complete SQL script, including `CREATE DATABASE`, `CREATE TABLE` (DDL), and all analytical queries (DQL) for generating reports and insights. |
| `Supply_Chain_Mega_Project_Demonstration.pdf` | The final project report and documentation detailing the project scope, methodology, data model, and final business recommendations. |

