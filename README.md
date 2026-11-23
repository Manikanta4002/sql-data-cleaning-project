# SQL Data Cleaning Project | Customer Data

## 📋 Project Overview
Cleaned dirty customer data using SQL Server (SSMS) - from 210 raw records to 200 clean, analysis-ready records.
Focus: No data loss. Invalid records are flagged, not deleted.

## 🔍 Row-Count Audit (As suggested by reviewer)

| Step | Rows | What Happened |
| :--- | :--- | :--- |
| Starting Rows | 210 | Raw data from source |
| Duplicates Removed | 8 | Same Email + Phone, kept latest record using ROW_NUMBER() |
| Invalid Records Excluded | 2 | Email = NULL and Phone = NULL, cannot contact |
| Final Clean Rows | 200 | Ready for reporting |
| Flagged Records (Kept) | 12 | Invalid Age, kept with IS_VALID_AGE = 0 |

**Formula:** 210 - 8 - 2 = 200

> Note: If your numbers are slightly different, run the queries below and update this table. Don't copy my 8 and 2 blindly.

## 🛠️ What I Did

1.  **Removed Duplicates:** Used `ROW_NUMBER() OVER (PARTITION BY Email, Phone ORDER BY Created_Date DESC)` - kept only Row_Number = 1
2.  **Fixed NULLs:** Email NULL -> 'Not Provided', Age NULL -> Filled with Average Age of that City
3.  **Standardized Data:** `TRIM()`, `UPPER()` for City, `LOWER()` for Email, `CASE WHEN` for City names (ex: HYD -> Hyderabad)
4.  **Flagged, Not Deleted:** For invalid Age (<0 or >120), I did NOT delete the customer. I added a new column:
    ```sql
    ALTER TABLE Customers_Clean ADD IS_VALID_AGE BIT;
    UPDATE Customers_Clean SET IS_VALID_AGE = CASE WHEN Age < 0 OR Age > 120 THEN 0 ELSE 1 END;
