

/*==============================================================
Business Question 1:
Which incident types occur most frequently?

Purpose:
Identify the most common safety issues so that preventive
measures can be prioritized.
==============================================================*/

SELECT
    incident_type,
    COUNT(*) AS total_incidents
FROM logistics.safety_incidents
GROUP BY incident_type
ORDER BY total_incidents DESC;



/*==============================================================
Business Question 2:
Which drivers are involved in the highest number of incidents?

Purpose:
Identify drivers requiring additional safety training.
==============================================================*/

SELECT
    d.driver_id,
    CONCAT(d.first_name,' ',d.last_name) AS driver_name,
    COUNT(s.incident_id) AS total_incidents
FROM logistics.drivers d
JOIN logistics.safety_incidents s
ON d.driver_id=s.driver_id
GROUP BY
    d.driver_id,
    driver_name
ORDER BY total_incidents DESC
LIMIT 20;



/*==============================================================
Business Question 3:
Which trucks are involved in the highest number of incidents?

Purpose:
Determine whether certain vehicles require replacement or
mechanical inspection.
==============================================================*/

SELECT
    truck_id,
    COUNT(*) AS total_incidents
FROM logistics.safety_incidents
GROUP BY truck_id
ORDER BY total_incidents DESC
LIMIT 20;



/*==========================================================
Business Question 4:
How many incidents were preventable?

Purpose:
Measure the percentage of avoidable safety incidents.
==========================================================*/

SELECT
    preventable_flag,
    COUNT(*) AS total_incidents,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM logistics.safety_incidents
GROUP BY preventable_flag
ORDER BY total_incidents DESC;



/*==============================================================
Business Question 5:
Which incident types generate the highest claim cost?

Purpose:
Identify financially expensive safety risks.
==============================================================*/

SELECT
    incident_type,
    COUNT(*) AS incidents,
    ROUND(SUM(claim_amount),2) AS total_claim_amount,
    ROUND(AVG(claim_amount),2) AS avg_claim_amount
FROM logistics.safety_incidents
GROUP BY incident_type
ORDER BY total_claim_amount DESC;



/*==============================================================
Business Question 6:
Which drivers have the highest total claim amount?

Purpose:
Identify drivers associated with the highest financial risk.
==============================================================*/

SELECT
    d.driver_id,
    CONCAT(d.first_name,' ',d.last_name) AS driver_name,
    ROUND(SUM(s.claim_amount),2) AS total_claim_amount
FROM logistics.drivers d
JOIN logistics.safety_incidents s
ON d.driver_id=s.driver_id
GROUP BY
    d.driver_id,
    driver_name
ORDER BY total_claim_amount DESC
LIMIT 20;



/*==============================================================
Business Question 7:
Driver Safety Ranking

Purpose:
Rank drivers based on the number of incidents and total
claim amount using a window function.
==============================================================*/

WITH driver_safety AS
(
SELECT

d.driver_id,

CONCAT(d.first_name,' ',d.last_name) AS driver_name,

COUNT(s.incident_id) AS total_incidents,

SUM(s.claim_amount) AS total_claim_amount

FROM logistics.drivers d

JOIN logistics.safety_incidents s

ON d.driver_id=s.driver_id

GROUP BY

d.driver_id,

driver_name
)

SELECT

*,

DENSE_RANK() OVER
(
ORDER BY
total_incidents ASC,
total_claim_amount ASC
) AS safety_rank

FROM driver_safety

ORDER BY safety_rank;

