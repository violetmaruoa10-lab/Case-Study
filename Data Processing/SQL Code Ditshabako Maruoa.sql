--Query to get a view of all  the columns in the table
SELECT*
FROM workspace.default.coffee_shop_analysis_case_study;


--Query to get more columns added to make analysing the table easier to read
SELECT*,
    
    CAST(REPLACE(unit_price, ',', '.') AS DOUBLE) AS unit_price_clean,

    date_format(transaction_date, 'MMMM') AS month, 
date_format(transaction_date, 'EEEE') AS day,  
    
    HOUR(transaction_time) AS hour,
    
CASE
  WHEN HOUR(transaction_time) BETWEEN 6 AND 9 THEN 'Morning'
  WHEN HOUR(transaction_time) BETWEEN 9 AND 12 THEN 'Late Morning'
  WHEN HOUR(transaction_time) BETWEEN 12 AND 15 THEN 'Afternoon'
  ELSE 'Evening'
END AS time_bucket,
CAST(REPLACE(unit_price, ',', '.') AS DOUBLE) * transaction_qty AS total_amount
FROM workspace.default.coffee_shop_analysis_case_study;

--Query for calculating the total amount per sales
SELECT
      store_location,
      store_id,
      product_type,
      transaction_qty,
    unit_price * transaction_qty AS total_amount
    --calculation for getting the total amount per transaction quantity
    
FROM workspace.default.coffee_shop_analysis_case_study;

----Query for calculating the total revenue by category
SELECT
    product_category,
    SUM(unit_price * transaction_qty) AS total_revenue
    --calculation for getting the total revenue
FROM workspace.default.coffee_shop_analysis_case_study
GROUP BY product_category
ORDER BY total_revenue DESC;
--Ctegory with the highest revenue was coffee with a total of 269952.45 and the least being packaged chocolate with a total of 4407 in revenue



---Query for determining the time brackets total revenue
SELECT 
        SUM(unit_price * transaction_qty) AS total_revenue,
    
CASE
  WHEN HOUR(transaction_time) BETWEEN 6 AND 9 THEN 'Morning'
  WHEN HOUR(transaction_time) BETWEEN 9 AND 12 THEN 'Late Morning'
  WHEN HOUR(transaction_time) BETWEEN 12 AND 15 THEN 'Afternoon'
  ELSE 'Evening'
END AS time_bucket
FROM workspace.default.coffee_shop_analysis_case_study
GROUP BY
  CASE
    WHEN HOUR(transaction_time) BETWEEN 6 AND 9 THEN 'Morning'
    WHEN HOUR(transaction_time) BETWEEN 9 AND 12 THEN 'Late Morning'
    WHEN HOUR(transaction_time) BETWEEN 12 AND 15 THEN 'Afternoon'
    ELSE 'Evening'
  END

ORDER BY total_revenue DESC;
---Most sales are made in the mornings while the least amount of sales are in the afternoon bucket

--Query for checking the best selling products
SELECT
      product_type,
      SUM(transaction_qty) AS total_sold
FROM workspace.default.coffee_shop_analysis_case_study
GROUP BY product_type
ORDER BY total_sold DESC;
-- the product type bought the most was cofee with a total of 89250 and the least bought wasgreen beans with only 134 

--Query to check category performance
SELECT
      product_category,
      SUM(transaction_qty) AS total_sold
FROM workspace.default.coffee_shop_analysis_case_study
GROUP BY product_category
ORDER BY total_sold DESC;


--Query to check revenue by store location

SELECT
    store_location,
    ROUND(SUM(CAST(REPLACE(unit_price, ',', '.') AS DOUBLE) * transaction_qty), 2) AS total_revenue
FROM workspace.default.coffee_shop_analysis_case_study
WHERE MONTH(transaction_date) BETWEEN 1 AND 6
GROUP BY store_location
ORDER BY total_revenue DESC;
--Best performing store location is Hell's Kitchen followed by Astoria and Lower Manhattan in last place
