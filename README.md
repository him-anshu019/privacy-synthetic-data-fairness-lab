# Privacy-Preserving Synthetic Data & Fairness Lab

Compare real and synthetic tabular data for statistical similarity,
downstream model utility and subgroup performance.

## Analyst
- Data profiling
- Distribution comparison
- Fairness dashboard

## Scientist
- Generate synthetic data
- Evaluate utility and privacy-risk indicators
- Compare fairness metrics and explain limits

## Status
Data engineering complete. EDA, dashboard and synthetic data in progress.

## Project files
- `data/raw` – original dataset (do not edit)
- `data/clean` – cleaned train and test data (CSV and Excel)
- `pipeline.py` – extracts, cleans and loads the data into MySQL
- `checks.sql` – data quality checks and dashboard views
- `data_dictionary.md` – column meanings and cleaning steps

## How to run
1. Install: `pip install pandas openpyxl sqlalchemy pymysql cryptography`
2. In MySQL: `CREATE DATABASE IF NOT EXISTS adult_db;`
3. Run: `python pipeline.py` (enter your MySQL root password)
4. Run `checks.sql` in MySQL Workbench

## Data source
UCI Adult dataset (1994 US Census).
