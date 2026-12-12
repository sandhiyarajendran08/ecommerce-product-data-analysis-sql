# Ecommerce Product Data Analysis Using SQL & Databricks

## Project Overview

This project focuses on analyzing ecommerce product data using SQL in Databricks. It follows the Medallion Architecture (Bronze, Silver, and Gold layers) to organize raw data, perform data cleaning and transformations, and generate business-oriented analytical insights.

The project demonstrates how SQL can be used to build a structured data processing workflow and transform raw ecommerce product information into analytics-ready datasets.

## Project Objectives

- Organize ecommerce product data using Medallion Architecture.
- Store and process raw data in the Bronze layer.
- Clean and transform data in the Silver layer.
- Generate business analytics in the Gold layer.
- Analyze product categories, pricing, discounts, and product performance.

## Technologies Used

- SQL
- Databricks
- Databricks SQL
- Medallion Architecture
- Data Analytics

## Project Architecture

**Bronze → Silver → Gold**

### 1. Bronze Layer – Raw Data

- Ingest and store raw ecommerce product data.
- Preserve the original source information.
- Prepare data for downstream transformations.

### 2. Silver Layer – Data Cleaning and Transformation

- Clean and standardize product data.
- Handle duplicate and inconsistent records.
- Transform product attributes.
- Prepare structured data for analytics.

### 3. Gold Layer – Business Analytics

Generate analytical datasets and insights, including:

- Category Summary
- Discount Status Analysis
- Discount Category Analysis
- Price Category Analysis
- Top Discounted Products

## Project Structure

```text
## Project Structure

ecommerce-product-data-analysis-sql/
│
├── screenshots/
│   ├── 01_bronze_layer_output.png
│   ├── 02_silver_layer_output.png
│   ├── 03_gold_layer_output.png
│   ├── 04_pipeline_execution.png
│   └── 05_databricks_workspace_queries.png
│
├── 01_bronze_layer.sql
├── 02_silver_layer.sql
├── 03_gold_layer.sql
└── README.md
```

## Key Analytical Areas

- Product category analysis
- Product pricing analysis
- Discount percentage analysis
- Discount validation
- Top discounted product identification
- Product performance analysis

## Project Execution

The SQL workflow is organized into three layers:

1. Execute Bronze layer queries.
2. Execute Silver layer transformations.
3. Execute Gold layer analytical queries.
4. Review the generated analytical results.

## Key Learning Outcomes

- Writing SQL queries in Databricks.
- Implementing Medallion Architecture.
- Performing data cleaning and transformations.
- Developing business-oriented analytical queries.
- Building structured data analytics workflows.

## Author

**San**

GitHub: https://github.com/sandhiyarajendran08

LinkedIn: https://linkedin.com/in/sandhiya-r-4b3153338
