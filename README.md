# SQL Task 3 Deliverables (MySQL Workbench style)

## Files
- queries_task3.sql: Full SQL script (schema + table + analysis queries)
- sales_summary.csv: Exported summary (Category x Region) with COUNT/SUM/AVG on Sales
- train.csv: Source data

## Dataset quick check
- CSV rows: 9800
- Columns: 18

## What the SQL script does

### 1. Create schema + table
Creates schema `superstore` and table `orders_train` with
- `DATE` for Order Date and Ship Date
- `DECIMAL(12,4)` for Sales
- `INT` for Row ID and Postal Code (Postal Code is nullable because there are missing values)
- `VARCHAR` sizes based on max observed lengths in the CSV

### 2. Importing via MySQL Workbench
Uses the Table Data Import Wizard (recommended). The script also includes an optional `LOAD DATA LOCAL INFILE` block.

### 3. Verification queries
- `SELECT * ... LIMIT 10` for spot checking
- `SELECT COUNT(*)` to confirm SQL row count matches the CSV row count

### 4. Filtering + sorting
Example query filters to `category = 'Technology'` and sorts by `sales DESC` to find top sales items.

### 5. Summary reports (aggregations)
- Category summary with `COUNT(*)`, `SUM(sales)`, `AVG(sales)`
- Region summary with `COUNT(*)`, `SUM(sales)`, `AVG(sales)`
- Category x Region cross summary

### 6. HAVING
Filters grouped categories to only those with `SUM(sales) > 100000`.

### 7. BETWEEN + LIKE
- `BETWEEN` for a date range (example month) to create a monthly sales report
- `LIKE` for customer name searches (example contains `Smith`)

### 8. Export to CSV (Workbench)
Run the included Category x Region summary query, then export the Result Grid to CSV.
This repo includes `sales_summary.csv` created from that same query logic.
