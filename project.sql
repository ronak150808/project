1. Get all email in uppercase.
use try
select * from customers
select upper(country) from customers
2. Show employee names in lowercase.
select * from customers

SELECT LOWER(country) FROM customers

3. Extract the first 5 characters of each product name.
SELECT SUBSTRING(product_name, 1, 5) FROM products
select substring(product_name,1,5) from products


4. Show the length of each city name.
use alldata

SELECT * FROM PRODUCTS

SELECT LENGTH(CATEGORY) AS category_length from products

5. Remove extra spaces from customer addresses.
SELECT * FROM CUSTOMERS
SELECT TRIM(CATEGORY) FROM PRODUCTS;

6. Replace "Ltd" with "Limited" in company names.

SELECT REPLACE(payment_method,"Credit Card","credit_card") FROM Payments
7. query for alphabetical order in country name
select * from customers
order by COUNTRY ASC
8.
SELECT country, COUNT(CUSTOMER_NAME)  FROM customers
GROUP BY country
HAVING COUNT(CUSTOMER_NAME) > 5
ORDER BY COUNT(CUSTOMER_NAME)  DESC;

#####Count customers by country, only show countries with more than 5 customers, sorted by count###

SELECT COUNTRY, COUNT(CUSTOMER_NAME) FROM CUSTOMERS
WHERE CUSTOMER_NAME IS NOT NULL
GROUP BY COUNTRY
HAVING COUNT(CUSTOMER_NAME) >5
ORDER BY COUNT(CUSTOMER_NAME) DESC

###COUNT CUSTOMERS BY COUNTRY####

SELECT COUNTRY,COUNT(CUSTOMER_NAME) FROM CUSTOMERS
GROUP BY COUNTRY

###COUNT CUSTOMER BY EMAIL DOMAIN###
SELECT email,count(customer_name) FROM CUSTOMERS
group by email


#### Top 3 countries with most customers####
select country,count(customer_name) from customers
group by country
order by count(customer_name) desc
limit 3

### show country fewer than 10 customers ###
select country, count(customer_name)from customers
group by country
having count(customer_name)<5
