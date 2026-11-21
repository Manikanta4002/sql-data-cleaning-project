# SQL Data Cleaning Project

## Project Overview
Cleaned 200+ dirty customer records using SQL Server (SSMS).
Real company data is always dirty, so this project shows how to make it clean and ready for analysis.

## Dirty Data Problems Found
- Duplicate rows (210 rows, 10 duplicates)
- Extra spaces in names
- Email in UPPER CASE and lower case mixed
- City in different formats: hyderabad, HYDERABAD, Mumbai
- Wrong Age values: 'NULL', 'abc'
- NULL Phone numbers
- Empty City values

## Cleaning Steps Used
1. Removed duplicates using DISTINCT
2. Removed extra spaces using TRIM / LTRIM / RTRIM
3. Standardized Email using LOWER()
4. Standardized City & Name using UPPER() + LOWER()
5. Fixed Age using CASE WHEN + CAST()
6. Fixed Date using TRY_CAST()
7. Filled NULL Age with average (35)
8. Filled NULL Phone with 'Not Available'
9. Deleted rows where City was empty

## Tools Used
- SQL Server Management Studio (SSMS)
- SQL: GROUP BY, CASE WHEN, CAST, TRIM, DISTINCT

## Final Result
- Raw Data: 210 Rows (Dirty)
- Clean Data: 200 Rows (Clean)
- City-wise Count and Average Age Report Created

## How to Run
1. Open SSMS
2. Open `data_cleaning.sql`
3. Press F5 to run full file

## Author
Manikanta - Aspiring Data Analyst
GitHub: github.com/Manikanta4002

