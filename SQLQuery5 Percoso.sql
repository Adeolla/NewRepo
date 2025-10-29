 SELECT * 
 FROM orders


 
 SELECT *
 FROM accounts

 SELECT Id, name , primary_poc
 FROM accounts;

 --The area sales manager requested for the order id, total quantity...........
 SELECT ID, total, total_amt_usd
 FROM orders
 WHERE total_amt_usd <= 1000

 --2. How many times was the Facebook channel used in wev events data?
 SELECT DISTINCT (channel)
 FROM web_events
 GROUP BY channel

 SELECT name
 FROM accounts
 WHERE name LIKE '%de%'
 ORDER BY name DESC

-- Use the web_events table to find all information regarding individuals who were 
--contacted via organic or AdWords channels and sort it from the earliest date contacted.

SELECT *
FROM web_events
WHERE channel = 'adwords' OR channel = 'organic' 
ORDER BY occurred_at ASC;

--Get the list of orders received where the standard quantity is greater than 1000 
--and account_id's are 1001, 2671, and 3111. Sort the output by id.
SELECT *
FROM orders
WHERE standard_qty > 100
  AND account_id IN (1001, 2671, 3111)
ORDER BY id

--Write a query that displays the order date and standard quantity data for all orders 
--where ordered standard paper is between 500 and 600.

SELECT occurred_at , standard_qty 
FROM orders
WHERE standard_qty BETWEEN 500 AND 400;

--JOINS ; LEFT JOIN , RIGHT JOIN , INNER JOINS, FULL OUTER JOINS

SELECT * 
FROM orders o
LEFT JOIN accounts a
ON o.account_id = a.id
LEFT JOIN web_events we
ON a.id = we.account_id
LEFT JOIN sales_reps sr
ON  sr.region_id = a.sales_rep_id
LEFT JOIN region r
ON r.id = sr.region_id


SELECT COUNT(*) AS TotalCustomers
FROM orders

SELECT account_id, a.name, SUM(total) AS Total_quantity
FROM orders o
LEFT JOIN accounts a
ON a.id = o.account_id
GROUP BY account_id, a.name
HAVING SUM(total) > 1000


