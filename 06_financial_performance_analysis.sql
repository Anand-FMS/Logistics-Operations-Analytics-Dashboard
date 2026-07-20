
/*==============================================================
Business Question 1:
Which load types generate the highest revenue?

Purpose:
Identify the most profitable freight categories.
==============================================================*/

SELECT
    load_type,
    COUNT(*) AS total_loads,
    ROUND(SUM(revenue),2) AS total_revenue,
    ROUND(AVG(revenue),2) AS avg_revenue
FROM logistics.loads
GROUP BY load_type
ORDER BY total_revenue DESC;



/*==============================================================
Business Question 2:
Which customers generate the highest revenue?

Purpose:
Identify key revenue-generating customers for strategic
account management.
==============================================================*/

SELECT
    c.customer_name,
    COUNT(l.load_id) AS total_loads,
    ROUND(SUM(l.revenue),2) AS total_revenue
FROM logistics.customers c
JOIN logistics.loads l
ON c.customer_id=l.customer_id
GROUP BY
    c.customer_name
ORDER BY total_revenue DESC
LIMIT 20;



/*==============================================================
Business Question 3:
How much revenue comes from fuel surcharges?

Purpose:
Measure the contribution of fuel surcharges to overall revenue.
==============================================================*/

SELECT

ROUND(SUM(fuel_surcharge),2) AS total_fuel_surcharge,

ROUND(AVG(fuel_surcharge),2) AS average_fuel_surcharge,

ROUND(
100*SUM(fuel_surcharge)/SUM(revenue),2
) AS fuel_surcharge_percentage

FROM logistics.loads;



/*==============================================================
Business Question 4:
How much revenue comes from accessorial charges?

Purpose:
Understand additional revenue generated from extra services.
==============================================================*/

SELECT

ROUND(SUM(accessorial_charges),2) AS total_accessorial_revenue,

ROUND(AVG(accessorial_charges),2) AS average_accessorial_charge,

COUNT(*) AS total_loads

FROM logistics.loads;



/*==============================================================
Business Question 5:
Which booking types generate the highest revenue?

Purpose:
Evaluate the profitability of different booking channels.
==============================================================*/

SELECT

booking_type,

COUNT(*) AS total_loads,

ROUND(SUM(revenue),2) AS total_revenue,

ROUND(AVG(revenue),2) AS average_revenue

FROM logistics.loads

GROUP BY booking_type

ORDER BY total_revenue DESC;



/*==============================================================
Business Question 6:
Which routes generate the highest average revenue?

Purpose:
Identify premium transportation corridors.
==============================================================*/

SELECT

r.origin_city,

r.destination_city,

COUNT(*) AS total_loads,

ROUND(AVG(l.revenue),2) AS average_revenue,

ROUND(SUM(l.revenue),2) AS total_revenue

FROM logistics.loads l

JOIN logistics.routes r

ON l.route_id=r.route_id

GROUP BY

r.origin_city,

r.destination_city

ORDER BY average_revenue DESC

LIMIT 20;



/*==============================================================
Business Question 7:
Which customers contribute the highest fuel surcharge revenue?

Purpose:
Understand which customers drive transportation fuel costs.
==============================================================*/

SELECT

c.customer_name,

ROUND(SUM(l.fuel_surcharge),2) AS fuel_surcharge,

ROUND(SUM(l.revenue),2) AS total_revenue

FROM logistics.customers c

JOIN logistics.loads l

ON c.customer_id=l.customer_id

GROUP BY c.customer_name

ORDER BY fuel_surcharge DESC

LIMIT 20;



/*==============================================================
Business Question 8:
Which customers generate high revenue but low shipment volume?

Purpose:
Identify premium customers with high-value shipments.
==============================================================*/

WITH customer_summary AS
(
SELECT

c.customer_name,

COUNT(l.load_id) AS shipment_count,

SUM(l.revenue) AS total_revenue

FROM logistics.customers c

JOIN logistics.loads l

ON c.customer_id=l.customer_id

GROUP BY c.customer_name
)

SELECT

customer_name,

shipment_count,

ROUND(total_revenue,2) AS total_revenue,

ROUND(total_revenue/shipment_count,2) AS revenue_per_load

FROM customer_summary

ORDER BY revenue_per_load DESC

LIMIT 20;