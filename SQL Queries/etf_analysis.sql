USE etf_analysis;

---Detect Missing NAV Values---
SELECT ETF_ID, ETF_Name
FROM etf_data
WHERE NAV IS NULL;

----Detect Invalid Prices----
SELECT ETF_Name, Market_Price
FROM etf_data
WHERE Market_Price < 0;

----Detect Invalid NAVValues---
SELECT ETF_Name, NAV
FROM etf_data
WHERE NAV < 0;

---Price vs NAV Difference Analysis------
SELECT 
ETF_Name,
NAV,
Market_Price,
ROUND((Market_Price - NAV),2) AS Price_Difference
FROM etf_data
ORDER BY Price_Difference DESC;

---Top ETFsby Trading Volume----
SELECT ETF_Name, Daily_Volume
FROM etf_data
ORDER BY Daily_Volume DESC
LIMIT 10;

---Region-wise ETF Distribution----
SELECT Region,
COUNT(*) AS ETF_Count
FROM etf_data
GROUP BY Region
ORDER BY ETF_Count DESC;

---Average NAV by Region---
SELECT 
Region,
ROUND(AVG(NAV),2) AS Avg_NAV
FROM etf_data
GROUP BY Region;

---Highest Expense Ratio ETFs---
SELECT 
ETF_Name,
Expense_Ratio
FROM etf_data
ORDER BY Expense_Ratio DESC
LIMIT 10;

---Detect Potential DataDuplicates----
SELECT ETF_Name, COUNT(*)
FROM etf_data
GROUP BY ETF_Name
HAVING COUNT(*) > 1;

---Data Quality Summary Report----
SELECT
COUNT(*) AS Total_ETFs,
SUM(CASE WHEN NAV IS NULL THEN 1 ELSE 0 END) AS Missing_NAV,
SUM(CASE WHEN Market_Price < 0 THEN 1 ELSE 0 END) AS Invalid_Price,
SUM(CASE WHEN NAV < 0 THEN 1 ELSE 0 END) AS Invalid_NAV
FROM etf_data;

---Identify ETFs with Large Price Deviation from NAV----
SELECT 
ETF_Name,
NAV,
Market_Price,
ABS(Market_Price - NAV) AS Price_Deviation
FROM etf_data
WHERE ABS(Market_Price - NAV) > 1
ORDER BY Price_Deviation DESC;