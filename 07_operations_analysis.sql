


/*==============================================================
Business Question 1:
Which facilities handle the highest shipment volume?

Purpose:
Identify the busiest logistics facilities for capacity planning.
==============================================================*/

SELECT
    facility_location,
    COUNT(*) AS maintenance_visits,
    ROUND(SUM(total_cost),2) AS maintenance_cost
FROM logistics.maintenance_records
GROUP BY facility_location
ORDER BY maintenance_visits DESC;



/*==============================================================
Business Question 2:
Which routes carry the highest shipment volume?

Purpose:
Identify the busiest transportation corridors.
==============================================================*/

SELECT
    r.origin_city,
    r.destination_city,
    COUNT(*) AS total_shipments
FROM logistics.loads l
JOIN logistics.routes r
ON l.route_id=r.route_id
GROUP BY
    r.origin_city,
    r.destination_city
ORDER BY total_shipments DESC
LIMIT 20;



/*==============================================================
Business Question 3:
Which routes generate the highest revenue per mile?

Purpose:
Identify the most profitable transportation corridors.
==============================================================*/

SELECT
    r.origin_city,
    r.destination_city,
    ROUND(SUM(l.revenue),2) AS total_revenue,
    ROUND(AVG(r.typical_distance_miles),2) AS avg_distance,
    ROUND(SUM(l.revenue)/AVG(r.typical_distance_miles),2) AS revenue_per_mile
FROM logistics.loads l
JOIN logistics.routes r
ON l.route_id=r.route_id
GROUP BY
    r.origin_city,
    r.destination_city
ORDER BY revenue_per_mile DESC
LIMIT 20;



/*==============================================================
Business Question 4:
Which routes require the highest transit time?

Purpose:
Identify long-duration transportation corridors.
==============================================================*/

SELECT
    origin_city,
    destination_city,
    typical_distance_miles,
    typical_transit_days
FROM logistics.routes
ORDER BY typical_transit_days DESC
LIMIT 20;



/*==============================================================
Business Question 5:
Which load types move the greatest total weight?

Purpose:
Understand operational demand across freight categories.
==============================================================*/

SELECT
    load_type,
    COUNT(*) AS total_shipments,
    SUM(weight_lbs) AS total_weight,
    ROUND(AVG(weight_lbs),2) AS avg_weight
FROM logistics.loads
GROUP BY load_type
ORDER BY total_weight DESC;



/*==============================================================
Business Question 6:
Which booking types dominate operations?

Purpose:
Understand demand across booking channels.
==============================================================*/

SELECT
    booking_type,
    COUNT(*) AS total_bookings,
    ROUND(SUM(revenue),2) AS total_revenue
FROM logistics.loads
GROUP BY booking_type
ORDER BY total_bookings DESC;



/*==============================================================
Business Question 7:
Which customers utilize the greatest number of routes?

Purpose:
Identify customers with the widest logistics network.
==============================================================*/

SELECT
    c.customer_name,
    COUNT(DISTINCT l.route_id) AS unique_routes_used,
    COUNT(l.load_id) AS total_shipments
FROM logistics.customers c
JOIN logistics.loads l
ON c.customer_id=l.customer_id
GROUP BY c.customer_name
ORDER BY unique_routes_used DESC
LIMIT 20;



/*==============================================================
Business Question 8:
Which routes have both high shipment volume and high revenue?

Purpose:
Identify strategically important transportation corridors.
==============================================================*/

WITH route_summary AS
(
SELECT

r.origin_city,

r.destination_city,

COUNT(*) AS shipment_count,

SUM(l.revenue) AS total_revenue

FROM logistics.loads l

JOIN logistics.routes r

ON l.route_id=r.route_id

GROUP BY

r.origin_city,

r.destination_city
)

SELECT

origin_city,

destination_city,

shipment_count,

ROUND(total_revenue,2) AS total_revenue,

ROUND(total_revenue/shipment_count,2) AS revenue_per_shipment

FROM route_summary

ORDER BY

total_revenue DESC,

shipment_count DESC

