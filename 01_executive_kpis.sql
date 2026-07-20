/*==========================================================
Business Question 1:
How many customers does the company currently serve?

Purpose:
Measure the overall customer base to understand the scale
of business operations.
==========================================================*/

SELECT
    COUNT(*) AS total_customers
FROM logistics.customers;



/*==========================================================
Business Question 2:
How many loads have been handled?

Purpose:
Measure the total freight volume processed by the company.
==========================================================*/

SELECT
    COUNT(*) AS total_loads
FROM logistics.loads;



/*==========================================================
Business Question 3:
How many trips have been completed?

Purpose:
Track the total transportation activities performed by the
fleet.
==========================================================*/

SELECT
    COUNT(*) AS total_trips
FROM logistics.trips;



/*==========================================================
Business Question 4:
How much total revenue has the company generated?

Purpose:
Measure overall business revenue generated from completed
loads.
==========================================================*/

SELECT
    ROUND(SUM(revenue), 2) AS total_revenue
FROM logistics.loads;



/*==========================================================
Business Question 5:
What is the average revenue earned per load?

Purpose:
Evaluate the average profitability of each freight load.
==========================================================*/

SELECT
    ROUND(AVG(revenue), 2) AS avg_revenue_per_load
FROM logistics.loads;



/*==========================================================
Business Question 6:
How much has the company spent on fuel?

Purpose:
Measure the overall fuel expenditure incurred during
transportation operations.
==========================================================*/

SELECT
    ROUND(SUM(total_cost), 2) AS total_fuel_cost
FROM logistics.fuel_purchases;



/*==========================================================
Business Question 7:
How much has the company spent on vehicle maintenance?

Purpose:
Measure total maintenance expenditure to monitor fleet
operating costs.
==========================================================*/

SELECT
    ROUND(SUM(total_cost), 2) AS total_maintenance_cost
FROM logistics.maintenance_records;



/*==========================================================
Business Question 8:
How many trucks are currently active?

Purpose:
Monitor the operational fleet available for transportation.
==========================================================*/

SELECT
    COUNT(*) AS active_trucks
FROM logistics.trucks
WHERE status = 'Active';



/*==========================================================
Business Question 9:
How many drivers are currently active?

Purpose:
Measure the available workforce supporting logistics
operations.
==========================================================*/

SELECT
    COUNT(*) AS active_drivers
FROM logistics.drivers
WHERE employment_status = 'Active';



/*==========================================================
Business Question 10:
What is the average fleet utilization rate?

Purpose:
Evaluate how effectively the company's trucks are being
utilized for transportation operations.
==========================================================*/

SELECT
    ROUND(
        AVG(utilization_rate) * 100,
        2
    ) AS fleet_utilization_rate_percentage
FROM logistics.truck_utilization_metrics;

/*==========================================================
Business Question 11:
How much revenue does the company generate per customer?

Purpose:
Measure the average revenue generated from each customer to
evaluate customer value and overall customer profitability.
==========================================================*/

SELECT
    ROUND(SUM(revenue) / COUNT(DISTINCT customer_id), 2) AS revenue_per_customer
FROM logistics.loads;



/*==========================================================
Business Question 12:
How much revenue is generated per trip?

Purpose:
Evaluate the average profitability of each transportation
trip and monitor operational efficiency.
==========================================================*/

SELECT
    ROUND(SUM(revenue) / COUNT(*), 2) AS revenue_per_trip
FROM logistics.loads;



/*==========================================================
Business Question 13:
What percentage of total revenue is spent on fuel?

Purpose:
Measure fuel expenses as a percentage of company revenue to
monitor operating cost efficiency.
==========================================================*/

SELECT
    ROUND(
        (
            (SELECT SUM(total_cost)
             FROM logistics.fuel_purchases)
            /
            (SELECT SUM(revenue)
             FROM logistics.loads)
        ) * 100,
        2
    ) AS fuel_cost_percentage;



/*==========================================================
Business Question 14:
What percentage of total revenue is spent on maintenance?

Purpose:
Assess how much of the company's revenue is consumed by
maintenance expenses.
==========================================================*/

SELECT
    ROUND(
        (
            (SELECT SUM(total_cost)
             FROM logistics.maintenance_records)
            /
            (SELECT SUM(revenue)
             FROM logistics.loads)
        ) * 100,
        2
    ) AS maintenance_cost_percentage;



/*==========================================================
Business Question 15:
How many loads does each customer generate on average?

Purpose:
Measure average customer engagement and shipment frequency.
==========================================================*/

SELECT
    ROUND(
        COUNT(*)::NUMERIC /
        COUNT(DISTINCT customer_id),
        2
    ) AS avg_loads_per_customer
FROM logistics.loads;



/*==========================================================
Business Question 16:
How many trips does each driver complete on average?

Purpose:
Evaluate driver productivity and workforce utilization.
==========================================================*/

SELECT
    ROUND(
        COUNT(*)::NUMERIC /
        COUNT(DISTINCT driver_id),
        2
    ) AS avg_trips_per_driver
FROM logistics.trips;



/*==========================================================
Business Question 17:
How much revenue does each truck generate on average?

Purpose:
Measure the average revenue contribution of every truck in
the fleet.
==========================================================*/

SELECT
    ROUND(
        SUM(total_revenue) /
        COUNT(DISTINCT truck_id),
        2
    ) AS avg_revenue_per_truck
FROM logistics.truck_utilization_metrics;



/*==========================================================
Business Question 18:
What is the average maintenance cost per truck?

Purpose:
Evaluate maintenance expenditure for each fleet asset to
support maintenance planning and budgeting.
==========================================================*/

SELECT
    ROUND(
        SUM(total_cost) /
        COUNT(DISTINCT truck_id),
        2
    ) AS avg_maintenance_cost_per_truck
FROM logistics.maintenance_records;



/*==========================================================
Business Question 19:
What is the average fuel cost per truck?

Purpose:
Measure average fuel expenditure incurred by each truck and
monitor fleet operating efficiency.
==========================================================*/

SELECT
    ROUND(
        SUM(total_cost) /
        COUNT(DISTINCT truck_id),
        2
    ) AS avg_fuel_cost_per_truck
FROM logistics.fuel_purchases;



/*==========================================================
Business Question 20:
How much revenue is earned for every mile traveled?

Purpose:
Measure transportation efficiency by calculating the
average revenue generated per mile across the fleet.
==========================================================*/

SELECT
    ROUND(
        SUM(total_revenue) /
        SUM(total_miles),
        2
    ) AS revenue_per_mile
FROM logistics.truck_utilization_metrics;