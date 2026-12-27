Excel Data Cleaning & Analysis Notes
Dataset: Public Retail Sales Dataset (Superstore Sales Data, ~9,800 rows)
Cleaning & Formatting Steps:
1. Duplicates Check: Verified the dataset and removed duplicate records to ensure data accuracy.
2. Blank & Invalid Values: Checked all columns for blank, missing, or invalid entries and verified consistent numeric formatting for the Sales column.
3. Date & Text Formatting: Split and formatted the Order Date column to extract the Order Year, and standardized column formatting. (No extra leading or trailing spaces were present in the cells, so TRIM was not needed.)
4. Calculated Columns (Formulas):
  - IF & VLOOKUP/XLOOKUP: Added calculated/lookup columns as required by the task.
  - SUMIFS (Year-Region-Sales): Calculates total sales dynamically for each row's Order Year and Region.
  - COUNTIFS (Year-Region-Count): Counts total orders dynamically for each row's Order Year and Region.
5. Final Verification: Checked formula outputs across the dataset (rows 2 to 9,800) and saved the cleaned workbook as an .xlsx file.
