-- Xom Data · Delivery performance by size class
-- Problem: https://xomdata.com/practice/medium-case-160
-- Solved: 2026-08-18

WITH a AS (
    SELECT
        t.vehicle_type,
        t.capacity_tons,
        CASE
            WHEN t.capacity_tons >= 10 THEN 'Large Truck'
            WHEN t.capacity_tons >= 5 THEN 'Medium Truck'
            ELSE 'Small Truck'
        END AS size_class,
        COUNT(s.id) AS shipment_count,
        COUNT(*) FILTER (WHERE d.results = 'success') AS delivered
    FROM trucks t
    LEFT JOIN shipments s ON s.truck_id = t.id
    LEFT JOIN deliveries d ON d.shipment_id = s.id
    GROUP BY t.vehicle_type, t.capacity_tons
),
b AS (
    SELECT *,
           ROUND(delivered * 100.0 / NULLIF(shipment_count, 0), 2) AS delivery_rate
    FROM a
)
SELECT
    vehicle_type,
    capacity_tons,
    shipment_count,
    size_class,
    delivered,
    delivery_rate,
    RANK() OVER (
        PARTITION BY size_class
        ORDER BY delivery_rate DESC
    ) AS rank_in_size
FROM b
ORDER BY size_class, rank_in_size, vehicle_type;
