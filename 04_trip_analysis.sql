/*==============================================================
Business Question 1:
Which trips generated the highest revenue?

Purpose:
Identify the most profitable shipments along with their routes.
==============================================================*/

SELECT
    t.trip_id,
    l.load_id,
    r.origin_city,
    r.destination_city,
    ROUND(l.revenue,2) AS revenue
FROM logistics.trips t
JOIN logistics.loads l
    ON t.load_id = l.load_id
JOIN logistics.routes r
    ON l.route_id = r.route_id
ORDER BY revenue DESC
LIMIT 20;



/*==============================================================
Business Question 2:
Which trips covered the longest distance?
Purpose:
Identify long-haul transportation routes.
==============================================================*/

SELECT
    trip_id,
    driver_id,
    truck_id,
    actual_distance_miles
FROM logistics.trips
ORDER BY actual_distance_miles DESC
LIMIT 20;



/*==============================================================
Business Question 3:
Which trips took the longest duration?
Purpose:
Find inefficient or unusually long trips.
==============================================================*/

SELECT
    trip_id,
    driver_id,
    truck_id,
    actual_duration_hours
FROM logistics.trips
ORDER BY actual_duration_hours DESC
LIMIT 20;



/*==============================================================
Business Question 4:
Which trips consumed the most fuel?
Purpose:
Identify fuel-intensive trips.
==============================================================*/

SELECT
    trip_id,
    driver_id,
    fuel_gallons_used,
    actual_distance_miles
FROM logistics.trips
ORDER BY fuel_gallons_used DESC
LIMIT 20;



/*==============================================================
Business Question 5:
Which trips have the best fuel efficiency?
Purpose:
Measure MPG performance.
==============================================================*/

SELECT
    trip_id,
    driver_id,
    ROUND(average_mpg,2) AS average_mpg
FROM logistics.trips
ORDER BY average_mpg DESC
LIMIT 20;



/*==============================================================
Business Question 6:
Which trips experienced the highest idle time?
Purpose:
Identify delays and operational inefficiencies.
==============================================================*/

SELECT
    trip_id,
    driver_id,
    ROUND(idle_time_hours,2) AS idle_hours
FROM logistics.trips
ORDER BY idle_hours DESC
LIMIT 20;



/*==============================================================
/*==============================================================
Business Question 7:
How are trips distributed based on travel distance?

Purpose:
Understand the mix of short-haul, medium-haul and long-haul trips.
==============================================================*/

SELECT

CASE

WHEN actual_distance_miles < 200 THEN 'Short Haul'

WHEN actual_distance_miles BETWEEN 200 AND 500 THEN 'Medium Haul'

ELSE 'Long Haul'

END AS trip_category,

COUNT(*) AS total_trips

FROM logistics.trips

GROUP BY trip_category

ORDER BY total_trips DESC;


/*==============================================================
Business Question 8:
Which drivers travelled the maximum distance?
Purpose:
Measure driver workload.
==============================================================*/

SELECT
    d.driver_id,
    CONCAT(d.first_name,' ',d.last_name) AS driver_name,
    ROUND(SUM(t.actual_distance_miles),2) AS total_distance
FROM logistics.drivers d
JOIN logistics.trips t
ON d.driver_id=t.driver_id
GROUP BY
    d.driver_id,
    driver_name
ORDER BY total_distance DESC
LIMIT 20;



/*==============================================================
Business Question 9:
Which trucks travelled the maximum distance?
Purpose:
Measure fleet utilization.
==============================================================*/

SELECT
    truck_id,
    ROUND(SUM(actual_distance_miles),2) AS total_distance
FROM logistics.trips
GROUP BY truck_id
ORDER BY total_distance DESC;



/*==============================================================
Business Question 10:
What is the average performance of all trips?
Purpose:
Create benchmark KPIs for management.
==============================================================*/

SELECT
    ROUND(AVG(actual_distance_miles),2) AS avg_distance,
    ROUND(AVG(actual_duration_hours),2) AS avg_duration_hours,
    ROUND(AVG(fuel_gallons_used),2) AS avg_fuel_used,
    ROUND(AVG(average_mpg),2) AS avg_mpg,
    ROUND(AVG(idle_time_hours),2) AS avg_idle_hours
FROM logistics.trips;





/*==============================================================
Business Question 11:
Which transportation routes generated the highest revenue?

Purpose:
Identify the most profitable logistics corridors.
==============================================================*/

SELECT
    r.origin_city,
    r.destination_city,
    COUNT(*) AS total_loads,
    ROUND(SUM(l.revenue),2) AS total_revenue
FROM logistics.loads l
JOIN logistics.routes r
    ON l.route_id = r.route_id
GROUP BY
    r.origin_city,
    r.destination_city
ORDER BY total_revenue DESC
LIMIT 20;