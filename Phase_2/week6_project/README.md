# Cryptocurrency ETL Pipeline
- Data Engineering Bootcamp – Phase 2, Week 6 Project

# Goal
Develop an automated ETL pipeline that collects cryptocurrency market data from an API, applies data transformation and validation rules, and stores the results in a PostgreSQL database. The pipeline is designed to support reliable data ingestion, maintain data quality, and provide a foundation for analytics and reporting.

# Key Features
- API data extraction
- Data cleaning and transformation
- Duplicate handling and validation
- PostgreSQL database loading
- ETL logging and monitoring
- Automated daily execution

# Technologies Used
**Programming Language: **
  - Python
**Database:**
  - PostgreSQL
**Libraries & Tools:**
  - SQLAlchemy
  - Pandas
  - Requests
  - Python-dotenv

# How to Run
This project includes three python scripts and two sql scripts:

1. Main Run Script (main_run.py)
  - Fetches API records
  - Transforms the data
  - Creates the necessary tables
  - Inserts the transformed data into each table

2. Daily Run Script (daily_run.py)
  - Fetches API records
  - Transforms the data
  - Upserts new coins into the coins table
  - Inserts the transformed data into each table

3. Logger Setup Script (logger_setup.py)
  - Universal logger setup used by main_run.py and daily_run.py

4. Schema and Indexes Creation (creation_schema.sql)
  - Scripts on creating raw tables, dim tables, fact tables, and indexes

5. Turning raw data to cleaned data (dim_fact_insert.sql)
  - Inserting cleaned data to dim and fact tables

# Logs
- main_run_logs.log
- daily_run_logs.log
