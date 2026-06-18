# SQL First Project

This project demonstrates SQL techniques for retail sales analysis using PostgreSQL.  
It covers data cleaning, exploration, and solving business problems with queries.

## 📂 Files
- **SQL - Retail Sales Analysis_utf.csv** → Dataset containing retail sales transactions  
- **sql_project_1.sql** → SQL scripts for cleaning, exploring, and analyzing sales  
- **README.md** → Documentation for the project  

## 🎯 Objectives
- Create and structure the `info` table for retail sales data  
- Clean data by identifying and removing null values  
- Explore dataset to understand sales, customers, and categories  
- Solve business problems using SQL queries (totals, averages, rankings, partitions)  
- Apply advanced SQL concepts like CTEs and window functions  

## 🛠️ Key Queries
1. **Data Cleaning**
   - Identify and delete rows with null values across all columns.

2. **Exploration**
   - Count total sales, unique customers, and distinct categories.

3. **Business Analysis**
   - Sales made on a specific date (`2022-11-05`)  
   - Clothing category sales in November 2022 with quantity > 3  
   - Total revenue and orders per category  
   - Average age of customers buying Beauty products  
   - Transactions with total sale > 1000  

4. **Aggregations**
   - Transactions by gender and category  
   - Average monthly sales and best-selling month per year (using `RANK()`)  
   - Top 5 customers by total sales  
   - Unique customers per category  

5. **Time-Based Analysis**
   - Classify sales into shifts (Morning, Afternoon, Evening) using `EXTRACT(HOUR)`  
   - Count transactions per shift with a CTE (`WITH hourly_sale`)  

## 📊 Results
- Clean dataset with nulls removed  
- Insights into customer base and product categories  
- Identification of top-selling months and customers  
- Shift-based sales distribution for time-of-day analysis  

## 🚀 How to Run
1. Import the dataset into PostgreSQL.  
2. Run `sql_project_1.sql` step by step to replicate cleaning, exploration, and analysis.  
3. Review results for business insights.  

## 🧩 Skills Demonstrated
- SQL table creation and schema design  
- Data cleaning with `WHERE` and `DELETE`  
- Aggregations (`SUM`, `AVG`, `COUNT`, `DISTINCT`)  
- Grouping and filtering with `GROUP BY` and `HAVING`  
- Window functions (`RANK`, `PARTITION BY`)  
- Common Table Expressions (CTEs) for modular queries  

## 🏁 Conclusion

This project showcases how SQL can be applied to real-world retail sales data for both data cleaning and business analysis.  
By building queries step by step — from removing nulls, exploring customers and categories, to applying window functions and CTEs — the project demonstrates practical problem-solving skills that are essential for data analyst roles.  

The analysis provides insights into:
- Customer behavior and demographics  
- Category-wise performance and revenue contribution  
- Time-based sales distribution (Morning, Afternoon, Evening)  
- Identification of top customers and best-selling months  

Overall, this project highlights proficiency in SQL fundamentals, advanced functions, and business-oriented analysis, making it a solid portfolio piece for aspiring data analysts.
