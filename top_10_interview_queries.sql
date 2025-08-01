-- 1. Most profitable coffee
SELECT coffee_name, SUM(CAST(REPLACE(money, 'R', '') AS DECIMAL(10,2))) AS total_revenue
FROM coffee_sales
GROUP BY coffee_name
ORDER BY total_revenue DESC;

-- 2. Customers with highest average spend
SELECT card, AVG(CAST(REPLACE(money, 'R', '') AS DECIMAL(10,2))) AS avg_spend
FROM coffee_sales
GROUP BY card
ORDER BY avg_spend DESC
LIMIT 10;

-- 3. Revenue by hour of day
SELECT hour_of_day, SUM(CAST(REPLACE(money, 'R', '') AS DECIMAL(10,2))) AS hourly_revenue
FROM coffee_sales
GROUP BY hour_of_day
ORDER BY hour_of_day;

-- 4. Coffee sales by weekday
SELECT Weekday, COUNT(*) AS total_sales
FROM coffee_sales
GROUP BY Weekday
ORDER BY total_sales DESC;

-- 5. Sales trend over months
SELECT Month_name, SUM(CAST(REPLACE(money, 'R', '') AS DECIMAL(10,2))) AS monthly_revenue
FROM coffee_sales
GROUP BY Monthsort, Month_name
ORDER BY Monthsort;

-- 6. Most frequently ordered coffee
SELECT coffee_name, COUNT(*) AS count
FROM coffee_sales
GROUP BY coffee_name
ORDER BY count DESC
LIMIT 1;

-- 7. Peak hour per weekday
SELECT Weekday, hour_of_day, COUNT(*) AS orders
FROM coffee_sales
GROUP BY Weekday, hour_of_day
ORDER BY Weekday, orders DESC;

-- 8. Percentage of cash vs card
SELECT cash_type, COUNT(*) * 100.0 / (SELECT COUNT(*) FROM coffee_sales) AS percentage
FROM coffee_sales
GROUP BY cash_type;

-- 9. Morning vs Evening sales
SELECT Time_of_Day, SUM(CAST(REPLACE(money, 'R', '') AS DECIMAL(10,2))) AS revenue
FROM coffee_sales
GROUP BY Time_of_Day;

-- 10. Highest single transaction
SELECT *
FROM coffee_sales
ORDER BY CAST(REPLACE(money, 'R', '') AS DECIMAL(10,2)) DESC
LIMIT 1;
