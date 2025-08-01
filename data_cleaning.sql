-- Convert money to decimal format for analysis
SELECT *, 
  CAST(REPLACE(money, 'R', '') AS DECIMAL(10,2)) AS money_cleaned
FROM coffee_sales;
