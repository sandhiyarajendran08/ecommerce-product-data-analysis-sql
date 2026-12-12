# Ecommerce Product Data Analysis Using SQL, Databricks & Apache Airflow

## Project Overview

This project demonstrates an end-to-end Ecommerce Product Data Analysis workflow using SQL in Databricks and Apache Airflow for pipeline orchestration.

It follows the Medallion Architecture (Bronze, Silver, and Gold) to ingest raw ecommerce product data, clean and transform product information, and generate business-oriented analytical insights.

Apache Airflow orchestrates the execution of the Bronze, Silver, and Gold Databricks workflows.

## Project Objectives

- Implement Medallion Architecture using Databricks SQL.
- Ingest and organize raw ecommerce product data.
- Clean and transform product information.
- Analyze product categories, pricing, and discounts.
- Automate workflow execution using Apache Airflow.
- Generate analytics-ready datasets for business analysis.

## Technologies Used

| Technology | Purpose |
|---|---|
| SQL | Data transformation and analysis |
| Databricks | Data processing and analytics |
| Apache Airflow | Workflow orchestration |
| Medallion Architecture | Data organization |
| Git & GitHub | Version control and project hosting |

## Project Architecture

**Bronze → Silver → Gold**

### 1. Bronze Layer – Raw Data

- Ingests raw ecommerce product data.
- Preserves source product information.
- Adds an ingestion timestamp.
- Creates the Bronze streaming table.

### 2. Silver Layer – Data Cleaning and Transformation

- Standardizes product names using `UPPER()` and `TRIM()`.
- Handles missing discount values using `COALESCE()`.
- Calculates discount amounts.
- Calculates discount percentages.
- Identifies discounted and non-discounted products.
- Categorizes products using SQL `CASE` statements.
- Filters invalid product records.

### 3. Gold Layer – Business Analytics

Creates a materialized view grouped by product category and discount status.

Key metrics include:

- Total products
- Average sale price
- Average promotional price
- Average discount amount
- Average discount percentage
- Minimum sale price
- Maximum sale price
- Total discount value

## Apache Airflow Orchestration

The project uses Apache Airflow to orchestrate the Databricks SQL pipeline.

**DAG file:** `savana_databricks_dag_sql.py`

The workflow contains three sequential tasks:

1. `bronze_refresh` – Executes the Bronze layer.
2. `silver_refresh` – Executes the Silver layer.
3. `gold_refresh` – Executes the Gold layer.

Each task depends on the successful completion of the previous layer.

## Project Execution Workflow

1. Extract and ingest ecommerce product data into the Bronze layer.
2. Clean and transform records in the Silver layer.
3. Generate business analytics in the Gold layer.
4. Orchestrate the pipeline using Apache Airflow.
5. Review the execution status and analytical results.

## Project Structure

```text
ecommerce-product-data-analysis-sql/
│
├── airflow/
│   └── dags/
│       └── savana_databricks_dag_sql.py
│
├── sql/
│   ├── 01_bronze_layer.sql
│   ├── 02_silver_layer.sql
│   └── 03_gold_layer.sql
│
├── screenshots/
│   ├── 01_bronze_layer_output.png
│   ├── 02_silver_layer_output.png
│   ├── 03_gold_layer_output.png
│   ├── 04_pipeline_execution.png
│   └── 05_table_structure.png
│
├── README.md
└── .gitignore
```

## Project Screenshots

### Bronze Layer Output
![Bronze Layer](screenshots/01_bronze_layer_output.png)

### Silver Layer Output
![Silver Layer](screenshots/02_silver_layer_output.png)

### Gold Layer Analytics
![Gold Layer](screenshots/03_gold_layer_output.png)

### Airflow Pipeline Execution
![Airflow Execution](screenshots/04_pipeline_execution.png)

### Databricks Table Structure
![Table Structure](screenshots/05_table_structure.png)

## Key Learning Outcomes

- Writing SQL queries in Databricks.
- Implementing Bronze, Silver, and Gold data layers.
- Performing data cleaning and transformation.
- Creating business-oriented analytical views.
- Orchestrating data workflows using Apache Airflow.
- Managing project code using Git and GitHub.

## Author

**San**

GitHub: https://github.com/sandhiyarajendran08

LinkedIn: https://linkedin.com/in/sandhiya-r-4b3153338
