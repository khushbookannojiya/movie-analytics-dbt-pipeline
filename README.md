# Movie Analytics Data Pipeline using dbt + SQL Server

## Project Overview

This project is an end-to-end analytics engineering pipeline built using:

- dbt
- SQL Server
- Python
- Pandas
- MovieLens Dataset

The goal of this project is to transform raw movie rating data into clean, analytics-ready datasets that can be used for reporting, dashboards, recommendation systems, and business insights.

---

# Business Problem

Streaming platforms generate huge amounts of raw user interaction data such as:

- movie ratings
- user activity
- tags
- movie metadata

Raw data is often inconsistent and not optimized for analytics.

Business teams need clean and reliable datasets to answer questions like:

- Which movies have the highest ratings?
- Which genres are most popular?
- Which movies receive the most engagement?
- What content performs best?

This project simulates a real-world analytics engineering workflow where raw CSV files are transformed into structured analytical models.

---

# Architecture

```text
Raw CSV Files
       ↓
Python Data Loader
       ↓
SQL Server Raw Schema
       ↓
dbt Staging Models
       ↓
Analytics Mart Tables
       ↓
Business Insights / Dashboarding
Technologies Used
Tool	Purpose
Python	Load raw CSV data
Pandas	Data ingestion
SQL Server	Data warehouse
dbt	Data transformation
SQL	Data modeling
Git & GitHub	Version control
Project Structure
netflix_project/
│
├── analyses/
├── logs/
├── models/
│   ├── staging/
│   │   ├── stg_movies.sql
│   │   ├── stg_ratings.sql
│   │   ├── stg_tags.sql
│   │   ├── stg_links.sql
│   │   └── schema.yml
│   │
│   └── marts/
│       └── fct_movie_ratings.sql
│
├── seeds/
├── target/
├── tests/
│
├── dbt_project.yml
├── load_raw_data.py
├── requirements.txt
├── .gitignore
└── README.md
Data Pipeline Workflow
Step 1: Raw Data Ingestion

MovieLens CSV files are loaded into SQL Server using Python and Pandas.

Tables loaded into the raw schema:

raw_movies
raw_ratings
raw_tags
raw_links
Step 2: Staging Layer

dbt staging models clean and standardize raw data.

Examples:

renaming columns
improving readability
standardizing naming conventions

Example:

movieId → movie_id
userId → user_id
Step 3: Analytics Mart Layer

A final fact table was created:

fct_movie_ratings

This table provides:

average movie rating
total ratings per movie
movie metadata

This layer is optimized for analytics and dashboarding.

Data Quality Testing

dbt tests were implemented using:

not_null
unique

This ensures reliability and consistency of analytical datasets.

Sample Business Insights

Using this pipeline, businesses can identify:

top-rated movies
most engaged content
genre popularity
user rating behavior
Key Skills Demonstrated
Analytics Engineering
Data Modeling
ETL/ELT Pipelines
SQL Development
dbt Transformations
Data Cleaning
Data Quality Testing
SQL Server Integration
Python Data Loading
GitHub Project Management
Future Improvements
Power BI Dashboard Integration
Recommendation System
Incremental dbt Models
Automated Scheduling
CI/CD Deployment
Cloud Data Warehouse Integration
Dataset

MovieLens Dataset:
https://grouplens.org/datasets/movielens/

Author

Khushboo Kannojiya

Aspiring Data Analyst / Analytics Engineer passionate about building real-world data projects using SQL, Python, dbt, and BI tools.