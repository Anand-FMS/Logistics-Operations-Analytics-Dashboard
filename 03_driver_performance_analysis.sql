/*==============================================================
Business Question 1:
Who are our top performing drivers by revenue?
==============================================================*/

SELECT
    d.driver_id,
    CONCAT(d.first_name,' ',d.last_name) AS driver_name,
    SUM(m.total_revenue) AS total_revenue,
    SUM(m.trips_completed) AS total_trips
FROM logistics.drivers d
JOIN logistics.driver_monthly_metrics m
ON d.driver_id = m.driver_id
GROUP BY
    d.driver_id,
    driver_name
ORDER BY total_revenue DESC
LIMIT 10;



/*==============================================================
Business Question 2:
Which drivers completed the highest number of trips?
==============================================================*/

SELECT
    d.driver_id,
    CONCAT(d.first_name,' ',d.last_name) AS driver_name,
    SUM(m.trips_completed) AS trips_completed
FROM logistics.drivers d
JOIN logistics.driver_monthly_metrics m
ON d.driver_id=m.driver_id
GROUP BY
    d.driver_id,
    driver_name
ORDER BY trips_completed DESC;



/*==============================================================
Business Question 3:
Which drivers have the best on-time delivery performance?
==============================================================*/

SELECT
    d.driver_id,
    CONCAT(d.first_name,' ',d.last_name) AS driver_name,
    ROUND(AVG(m.on_time_delivery_rate)*100,2) AS on_time_delivery_percentage
FROM logistics.drivers d
JOIN logistics.driver_monthly_metrics m
ON d.driver_id=m.driver_id
GROUP BY
    d.driver_id,
    driver_name
ORDER BY on_time_delivery_percentage DESC;



/*==============================================================
Business Question 4:
Which drivers consume the least fuel per mile?
(Higher MPG = Better efficiency)
==============================================================*/

SELECT
    d.driver_id,
    CONCAT(d.first_name,' ',d.last_name) AS driver_name,
    ROUND(AVG(t.average_mpg),2) AS average_mpg
FROM logistics.drivers d
JOIN logistics.trips t
ON d.driver_id=t.driver_id
GROUP BY
    d.driver_id,
    driver_name
ORDER BY average_mpg DESC;



/*==============================================================
Business Question 5:
Which drivers spend the highest idle time?
==============================================================*/

SELECT
    d.driver_id,
    CONCAT(d.first_name,' ',d.last_name) AS driver_name,
    ROUND(AVG(t.idle_time_hours),2) AS avg_idle_hours
FROM logistics.drivers d
JOIN logistics.trips t
ON d.driver_id=t.driver_id
GROUP BY
    d.driver_id,
    driver_name
ORDER BY avg_idle_hours DESC;



/*==============================================================
Business Question 6:
Which drivers are the most experienced?
==============================================================*/

SELECT
    driver_id,
    CONCAT(first_name,' ',last_name) AS driver_name,
    years_experience,
    employment_status
FROM logistics.drivers
ORDER BY years_experience DESC;



/*==============================================================
Business Question 7:
Which drivers generate the highest revenue per trip?
==============================================================*/

SELECT
    d.driver_id,
    CONCAT(d.first_name,' ',d.last_name) AS driver_name,
    ROUND(
        SUM(m.total_revenue)/
        SUM(m.trips_completed),
        2
    ) AS revenue_per_trip
FROM logistics.drivers d
JOIN logistics.driver_monthly_metrics m
ON d.driver_id=m.driver_id
GROUP BY
    d.driver_id,
    driver_name
ORDER BY revenue_per_trip DESC;



/*==============================================================
Business Question 8:
Which drivers are underutilized?
(Trips completed below company average)
==============================================================*/

WITH driver_summary AS
(
SELECT
    d.driver_id,
    CONCAT(d.first_name,' ',d.last_name) AS driver_name,
    SUM(m.trips_completed) AS total_trips
FROM logistics.drivers d
JOIN logistics.driver_monthly_metrics m
ON d.driver_id=m.driver_id
GROUP BY
    d.driver_id,
    driver_name
)

SELECT *
FROM driver_summary
WHERE total_trips<
(
SELECT AVG(total_trips)
FROM driver_summary
)
ORDER BY total_trips;



/*==============================================================
Business Question 9:
Who is the best driver within each experience level?
(Window Function)
==============================================================*/

WITH ranked_drivers AS
(
SELECT
    CONCAT(d.first_name,' ',d.last_name) AS driver_name,
    d.years_experience,
    SUM(m.total_revenue) AS total_revenue,
    DENSE_RANK() OVER
    (
        PARTITION BY d.years_experience
        ORDER BY SUM(m.total_revenue) DESC
    ) ranking
FROM logistics.drivers d
JOIN logistics.driver_monthly_metrics m
ON d.driver_id=m.driver_id
GROUP BY
    driver_name,
    d.years_experience
)

SELECT *
FROM ranked_drivers
WHERE ranking=1
ORDER BY years_experience DESC;



/*==============================================================
Business Question 10:
How many drivers are Active vs Terminated?
==============================================================*/

SELECT
    employment_status,
    COUNT(*) AS total_drivers
FROM logistics.drivers
GROUP BY employment_status
ORDER BY total_drivers DESC;