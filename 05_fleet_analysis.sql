
/*==============================================================
Business Question 1:
Which trucks generated the highest revenue?

Purpose:
Identify the fleet assets contributing the most revenue.
Useful for fleet expansion and replacement decisions.
==============================================================*/

SELECT
    t.truck_id,
    t.make,
    t.model_year,
    COUNT(tr.trip_id) AS total_trips,
    ROUND(SUM(l.revenue),2) AS total_revenue
FROM logistics.trucks t
JOIN logistics.trips tr
    ON t.truck_id = tr.truck_id
JOIN logistics.loads l
    ON tr.load_id = l.load_id
GROUP BY
    t.truck_id,
    t.make,
    t.model_year
ORDER BY total_revenue DESC
LIMIT 20;



/*==============================================================
Business Question 2:
Which trucks have the highest fleet utilization?

Purpose:
Identify the most utilized trucks and evaluate whether they
are generating sufficient revenue.
==============================================================*/

SELECT
    truck_id,
    ROUND(AVG(utilization_rate) * 100,2) AS utilization_percentage,
    SUM(trips_completed) AS total_trips,
    ROUND(SUM(total_revenue),2) AS revenue_generated
FROM logistics.truck_utilization_metrics
GROUP BY truck_id
ORDER BY utilization_percentage DESC;



/*==============================================================
Business Question 3:
Which trucks incur the highest maintenance expenses?

Purpose:
Identify expensive fleet assets that may require replacement
or preventive maintenance.
==============================================================*/

SELECT
    truck_id,
    COUNT(*) AS maintenance_events,
    ROUND(SUM(total_cost),2) AS maintenance_cost,
    ROUND(AVG(downtime_hours),2) AS avg_downtime_hours
FROM logistics.maintenance_records
GROUP BY truck_id
ORDER BY maintenance_cost DESC
LIMIT 20;



/*==============================================================
Business Question 4:
Which trucks are the most fuel efficient?

Purpose:
Identify vehicles providing the best mileage and lowest
fuel consumption.
==============================================================*/

SELECT
    truck_id,
    ROUND(AVG(average_mpg),2) AS average_mpg,
    SUM(total_miles) AS total_miles_driven
FROM logistics.truck_utilization_metrics
GROUP BY truck_id
ORDER BY average_mpg DESC;



/*==============================================================
Business Question 5:
Are older trucks still generating high revenue?

Purpose:
Support fleet replacement decisions by comparing truck age
with revenue generation.
==============================================================*/

SELECT
    t.truck_id,
    t.make,
    t.model_year,
    ROUND(SUM(u.total_revenue),2) AS total_revenue
FROM logistics.trucks t
JOIN logistics.truck_utilization_metrics u
    ON t.truck_id = u.truck_id
GROUP BY
    t.truck_id,
    t.make,
    t.model_year
ORDER BY
    t.model_year,
    total_revenue DESC;



/*==============================================================
Business Question 6:
Which trucks experience the highest downtime?

Purpose:
Identify fleet assets that frequently remain unavailable
for operations.
==============================================================*/

SELECT
    truck_id,
    ROUND(SUM(downtime_hours),2) AS total_downtime_hours,
    COUNT(*) AS maintenance_events
FROM logistics.maintenance_records
GROUP BY truck_id
ORDER BY total_downtime_hours DESC
LIMIT 20;



/*==============================================================
Business Question 7:
Which trucks are expensive to maintain despite low utilization?

Purpose:
Identify inefficient fleet assets that cost the company
more while being underutilized.
==============================================================*/

WITH utilization AS
(
    SELECT
        truck_id,
        AVG(utilization_rate) AS avg_utilization
    FROM logistics.truck_utilization_metrics
    GROUP BY truck_id
),

maintenance AS
(
    SELECT
        truck_id,
        SUM(total_cost) AS maintenance_cost
    FROM logistics.maintenance_records
    GROUP BY truck_id
)

SELECT
    m.truck_id,
    ROUND(m.maintenance_cost,2) AS maintenance_cost,
    ROUND(u.avg_utilization * 100,2) AS utilization_percentage
FROM maintenance m
JOIN utilization u
    ON m.truck_id = u.truck_id
ORDER BY
    maintenance_cost DESC,
    utilization_percentage ASC;



/*==============================================================
Business Question 8:
Which truck manufacturers generate the highest revenue?

Purpose:
Evaluate whether certain truck brands consistently
outperform others in revenue generation.
==============================================================*/

SELECT
    t.make,
    COUNT(DISTINCT t.truck_id) AS fleet_size,
    ROUND(SUM(u.total_revenue),2) AS total_revenue,
    ROUND(AVG(u.total_revenue),2) AS avg_revenue_per_truck
FROM logistics.trucks t
JOIN logistics.truck_utilization_metrics u
    ON t.truck_id = u.truck_id
GROUP BY t.make
ORDER BY total_revenue DESC;