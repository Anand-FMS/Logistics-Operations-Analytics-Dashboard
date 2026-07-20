
/*==================================================================================================================
Query 1 : Top 10 Revenue Generating Customers
--------------------------------------------------------------------------------------------------------------------
Business Question:
Which customers generate the highest revenue for the company?

Business Value:
• Identifies the most valuable customers.
• Helps management prioritize account management.
• Useful for customer retention strategies.


==================================================================================================================*/

SELECT
    c.customer_id,
    c.customer_name,
    c.customer_type,
    COUNT(l.load_id) AS total_loads,
    ROUND(SUM(l.revenue),2) AS total_revenue
FROM logistics.customers c
JOIN logistics.loads l
ON c.customer_id = l.customer_id
GROUP BY
    c.customer_id,
    c.customer_name,
    c.customer_type
ORDER BY total_revenue DESC
LIMIT 10;





/*==================================================================================================================
Query 2 : Revenue Contribution by Customer Type
--------------------------------------------------------------------------------------------------------------------
Business Question:
Which customer category contributes the highest revenue?

Business Value:
• Understand which market segment is most profitable.
• Helps marketing and sales teams target high-value customer segments.


==================================================================================================================*/

SELECT
    c.customer_type,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(l.load_id) AS total_loads,
    ROUND(SUM(l.revenue),2) AS total_revenue
FROM logistics.customers c
JOIN logistics.loads l
ON c.customer_id = l.customer_id
GROUP BY c.customer_type
ORDER BY total_revenue DESC;





/*==================================================================================================================
Query 3 : Average Revenue Per Load by Customer
--------------------------------------------------------------------------------------------------------------------
Business Question:
Which customers generate the highest average revenue per shipment?

Business Value:
• Identifies premium customers.
• Useful for pricing strategy and premium service offerings.


==================================================================================================================*/

SELECT
    c.customer_name,
    COUNT(l.load_id) AS total_loads,
    ROUND(AVG(l.revenue),2) AS avg_revenue_per_load
FROM logistics.customers c
JOIN logistics.loads l
ON c.customer_id = l.customer_id
GROUP BY c.customer_name
ORDER BY avg_revenue_per_load DESC
LIMIT 20;





/*==================================================================================================================
Query 4 : Revenue by Primary Freight Type
--------------------------------------------------------------------------------------------------------------------
Business Question:
Which freight type generates the highest business revenue?

Business Value:
• Helps identify the most profitable freight services.
• Useful for operational planning and investment decisions.


==================================================================================================================*/

SELECT
    c.primary_freight_type,
    COUNT(l.load_id) AS total_loads,
    ROUND(SUM(l.revenue),2) AS total_revenue
FROM logistics.customers c
JOIN logistics.loads l
ON c.customer_id = l.customer_id
GROUP BY c.primary_freight_type
ORDER BY total_revenue DESC;





/*==================================================================================================================
Query 5 : Revenue by Credit Terms
--------------------------------------------------------------------------------------------------------------------
Business Question:
Do customers with longer credit periods contribute more revenue?

Business Value:
• Assists finance teams in evaluating payment policies.
• Helps balance customer acquisition and cash flow.


==================================================================================================================*/

SELECT
    c.credit_terms_days,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    ROUND(SUM(l.revenue),2) AS total_revenue,
    ROUND(AVG(l.revenue),2) AS avg_load_revenue
FROM logistics.customers c
JOIN logistics.loads l
ON c.customer_id = l.customer_id
GROUP BY c.credit_terms_days
ORDER BY c.credit_terms_days;





/*==================================================================================================================
Query 6 : Customer Revenue Contribution Percentage
--------------------------------------------------------------------------------------------------------------------
Business Question:
What percentage of total company revenue is generated by each customer?

Business Value:
• Identifies customer dependency.
• Helps understand revenue concentration.
• Useful for executive dashboards.


==================================================================================================================*/

WITH customer_revenue AS
(
SELECT
    c.customer_name,
    ROUND(SUM(l.revenue),2) AS revenue
FROM logistics.customers c
JOIN logistics.loads l
ON c.customer_id=l.customer_id
GROUP BY c.customer_name
)

SELECT
    customer_name,
    revenue,
    ROUND(
        revenue*100/SUM(revenue) OVER(),
        2
    ) AS revenue_percentage
FROM customer_revenue
ORDER BY revenue DESC;





/*==================================================================================================================
Query 7 : Customer Revenue Ranking
--------------------------------------------------------------------------------------------------------------------
Business Question:
How do customers rank within each customer category based on revenue?

Business Value:
• Identifies top performers in every customer segment.
• Demonstrates advanced SQL Window Functions.


==================================================================================================================*/

WITH customer_rank AS
(
SELECT
    c.customer_type,
    c.customer_name,
    ROUND(SUM(l.revenue),2) AS total_revenue,

    DENSE_RANK() OVER
    (
        PARTITION BY c.customer_type
        ORDER BY SUM(l.revenue) DESC
    ) AS customer_rank

FROM logistics.customers c

JOIN logistics.loads l
ON c.customer_id=l.customer_id

GROUP BY
    c.customer_type,
    c.customer_name
)

SELECT *
FROM customer_rank
WHERE customer_rank<=5
ORDER BY customer_type,
customer_rank;





/*==================================================================================================================
Query 8 : High Revenue Customers with Below Average Shipment Volume
--------------------------------------------------------------------------------------------------------------------
Business Question:
Which customers generate high revenue despite having fewer shipments?

Business Value:
• Identifies premium customers.
• Useful for customer relationship management.
• Helps identify high-value strategic accounts.


==================================================================================================================*/

WITH customer_summary AS
(
SELECT
    c.customer_name,
    COUNT(l.load_id) AS total_loads,
    ROUND(SUM(l.revenue),2) AS total_revenue

FROM logistics.customers c

JOIN logistics.loads l
ON c.customer_id=l.customer_id

GROUP BY c.customer_name
)

SELECT *
FROM customer_summary

WHERE total_loads <
(
SELECT AVG(load_count)

FROM
(
SELECT
COUNT(*) AS load_count
FROM logistics.loads
GROUP BY customer_id
)x
)

ORDER BY total_revenue DESC;

