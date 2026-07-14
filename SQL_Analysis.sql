-- ============================================================
-- PROJECT : Customer Shopping Analysis
-- AUTHOR  : Sneha Kumari Meghwal
-- TOOLS   : MySQL | Power BI
-- DATASET : Customer Shopping Dataset
-- ============================================================

USE customer_shopping;

-- ============================================================
-- SECTION 1 : DATA EXPLORATION
-- ============================================================

-- 1. Preview Dataset
SELECT *
FROM customer
LIMIT 10;

-- 2. Total Customers
SELECT COUNT(*) AS total_customers
FROM customer;

-- 3. Total Revenue
SELECT ROUND(SUM(purchase_amount_usd),2) AS total_revenue
FROM customer;

-- 4. Average Purchase Amount
SELECT ROUND(AVG(purchase_amount_usd),2) AS average_purchase
FROM customer;

-- 5. Minimum & Maximum Purchase
SELECT
MIN(purchase_amount_usd) AS minimum_purchase,
MAX(purchase_amount_usd) AS maximum_purchase
FROM customer;

-- ============================================================
-- SECTION 2 : REVENUE ANALYSIS
-- ============================================================

-- Revenue by Category
SELECT category,
ROUND(SUM(purchase_amount_usd),2) AS total_revenue
FROM customer
GROUP BY category
ORDER BY total_revenue DESC;

-- Revenue by Location
SELECT location,
ROUND(SUM(purchase_amount_usd),2) AS total_revenue
FROM customer
GROUP BY location
ORDER BY total_revenue DESC;

-- Revenue by Season
SELECT season,
ROUND(SUM(purchase_amount_usd),2) AS total_revenue
FROM customer
GROUP BY season
ORDER BY total_revenue DESC;

-- Revenue by Shipping Type
SELECT shipping_type,
ROUND(SUM(purchase_amount_usd),2) AS total_revenue
FROM customer
GROUP BY shipping_type
ORDER BY total_revenue DESC;

-- Revenue by Payment Method
SELECT payment_method,
ROUND(SUM(purchase_amount_usd),2) AS total_revenue
FROM customer
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- Revenue by Subscription Status
SELECT subscription_status,
ROUND(SUM(purchase_amount_usd),2) AS total_revenue
FROM customer
GROUP BY subscription_status
ORDER BY total_revenue DESC;

-- ============================================================
-- SECTION 3 : CUSTOMER ANALYSIS
-- ============================================================

-- Customers by Gender
SELECT gender,
COUNT(*) AS total_customers
FROM customer
GROUP BY gender
ORDER BY total_customers DESC;

-- Customers by Payment Method
SELECT payment_method,
COUNT(*) AS total_customers
FROM customer
GROUP BY payment_method
ORDER BY total_customers DESC;

-- Customers by Subscription Status
SELECT subscription_status,
COUNT(*) AS total_customers
FROM customer
GROUP BY subscription_status;

-- Top 10 Locations by Customer Count
SELECT location,
COUNT(*) AS total_customers
FROM customer
GROUP BY location
ORDER BY total_customers DESC
LIMIT 10;

-- ============================================================
-- SECTION 4 : PRODUCT ANALYSIS
-- ============================================================

-- Top 10 Products by Revenue
SELECT item_purchased,
ROUND(SUM(purchase_amount_usd),2) AS total_revenue
FROM customer
GROUP BY item_purchased
ORDER BY total_revenue DESC
LIMIT 10;

-- Revenue by Color
SELECT color,
ROUND(SUM(purchase_amount_usd),2) AS total_revenue
FROM customer
GROUP BY color
ORDER BY total_revenue DESC;

-- Revenue by Size
SELECT size,
ROUND(SUM(purchase_amount_usd),2) AS total_revenue
FROM customer
GROUP BY size
ORDER BY total_revenue DESC;

-- ============================================================
-- SECTION 5 : DISCOUNT & PURCHASE ANALYSIS
-- ============================================================

-- Revenue by Discount
SELECT discount_applied,
ROUND(SUM(purchase_amount_usd),2) AS total_revenue
FROM customer
GROUP BY discount_applied;

-- Discounted Customers by Category
SELECT category,
COUNT(*) AS discounted_customers
FROM customer
WHERE discount_applied='Yes'
GROUP BY category
ORDER BY discounted_customers DESC;

-- Revenue by Purchase Frequency
SELECT frequency_of_purchases,
ROUND(SUM(purchase_amount_usd),2) AS total_revenue
FROM customer
GROUP BY frequency_of_purchases
ORDER BY total_revenue DESC;

-- Revenue by Previous Purchases
SELECT previous_purchases,
ROUND(SUM(purchase_amount_usd),2) AS total_revenue
FROM customer
GROUP BY previous_purchases
ORDER BY total_revenue DESC;

-- ============================================================
-- SECTION 6 : BUSINESS INSIGHTS
-- ============================================================

-- Average Purchase by Gender
SELECT gender,
ROUND(AVG(purchase_amount_usd),2) AS average_purchase
FROM customer
GROUP BY gender
ORDER BY average_purchase DESC;

-- Gender Wise Revenue
SELECT gender,
ROUND(SUM(purchase_amount_usd),2) AS total_revenue,
COUNT(*) AS total_customers,
ROUND(AVG(purchase_amount_usd),2) AS average_purchase
FROM customer
GROUP BY gender
ORDER BY total_revenue DESC;

-- Revenue by Age Group
SELECT
CASE
WHEN age < 25 THEN 'Young Adults'
WHEN age BETWEEN 25 AND 40 THEN 'Adults'
WHEN age BETWEEN 41 AND 60 THEN 'Middle Age'
ELSE 'Senior'
END AS age_group,
ROUND(SUM(purchase_amount_usd),2) AS total_revenue
FROM customer
GROUP BY age_group
ORDER BY total_revenue DESC;

-- Average Review Rating by Category
SELECT category,
ROUND(AVG(review_rating),2) AS average_rating
FROM customer
GROUP BY category
ORDER BY average_rating DESC;

-- ============================================================
-- SECTION 7 : WINDOW FUNCTIONS
-- ============================================================

-- Top 20 Highest Spending Customers
SELECT
customer_id,
purchase_amount_usd,
DENSE_RANK() OVER(ORDER BY purchase_amount_usd DESC) AS spending_rank
FROM customer
LIMIT 20;

-- Revenue Rank by Category
SELECT
category,
ROUND(SUM(purchase_amount_usd),2) AS revenue,
RANK() OVER(ORDER BY SUM(purchase_amount_usd) DESC) AS revenue_rank
FROM customer
GROUP BY category;

-- Top Customer in Each Payment Method
WITH customer_rank AS
(
SELECT
customer_id,
payment_method,
purchase_amount_usd,
ROW_NUMBER() OVER(
PARTITION BY payment_method
ORDER BY purchase_amount_usd DESC
) AS rn
FROM customer
)

SELECT *
FROM customer_rank
WHERE rn=1;

-- ============================================================
-- SECTION 8 : ADVANCED ANALYSIS
-- ============================================================

-- Subscription Status vs Payment Method
SELECT
subscription_status,
payment_method,
COUNT(*) AS total_customers
FROM customer
GROUP BY subscription_status,payment_method
ORDER BY total_customers DESC;

-- Gender vs Category
SELECT
gender,
category,
COUNT(*) AS total_purchase
FROM customer
GROUP BY gender,category
ORDER BY total_purchase DESC;

-- Top 10 Subscribed Locations
SELECT
location,
COUNT(*) AS subscribed_customers
FROM customer
WHERE subscription_status='Yes'
GROUP BY location
ORDER BY subscribed_customers DESC
LIMIT 10;

-- Shipping Preference of Subscribers
SELECT
shipping_type,
COUNT(*) AS subscribed_customers
FROM customer
WHERE subscription_status='Yes'
GROUP BY shipping_type
ORDER BY subscribed_customers DESC;

-- ============================================================
-- END OF PROJECT
-- ============================================================