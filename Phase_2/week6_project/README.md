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
- Error Handling
- Automated daily execution

# Technologies Used
Programming Language:
  - Python

Database:
  - PostgreSQL
    
Libraries & Tools:
  - Pandas
  - SQLAlchemy
  - Requests
  - Python-dotenv

# Data Source
  - Source: CoinGecko API
  - Data Type: Cryptocurrency market data
  - Format: JSON
  - Retrieval Method: REST API requests using the Python Requests library

# Project Components
This project consists of three Python scripts and two SQL scripts that work together to perform the ETL process.

1. Initial Load Script (main_run.py)
- Performs the first-time data load by:

  - Extracting cryptocurrency data from the API
  - Transforming and cleaning the raw data
  - Creating the required database tables
  - Loading data into raw, dimension, and fact tables

2. Daily Incremental Load Script (daily_run.py)
- Performs scheduled daily data updates by:

  - Extracting the latest cryptocurrency data from the API
  - Transforming and validating the data
  - Upserting new cryptocurrency records into the coins table
  - Loading new records into the warehouse tables

3. Logger Configuration (logger_setup.py)
- Provides centralized logging functionality for ETL execution, including:

  - Process tracking
  - Error logging
  - Execution monitoring

4. Database Schema Creation (creation_schema.sql)
- Creates the database objects required for the warehouse, including:

  - Raw tables
  - Dimension tables
  - Fact tables
  - Indexes

5. Data Warehouse Loading (dim_fact_insert.sql)
- Transforms raw data into analytical structures by:

  - Populating dimension tables
  - Populating fact tables
  - Maintaining warehouse relationships

<img width="1787" height="993" alt="image" src="https://github.com/user-attachments/assets/e16e07c6-e445-4223-b184-08c1b55d690f" />


# Logs
The ETL pipeline generates separate log files for monitoring and troubleshooting:

  - main_run_logs.log
  - daily_run_logs.log

# Execution Flow
1. Execute creation_schema.sql to create the warehouse schema, including raw tables, dimension tables, fact tables, and indexes.
   
2. Run main_run.py for the initial ETL load. This extracts cryptocurrency data from the API, transforms the data, and populates the data warehouse.

3. Execute dim_fact_insert.sql to populate and maintain the dimension and fact tables from the raw data.

4. Run daily_run.py for ongoing data ingestion. This processes new API data and updates the warehouse tables.

5. Review the generated log files (main_run_logs.log and daily_run_logs.log) to monitor ETL execution and troubleshoot issues.
