DROP DATABASE IF EXISTS logistics_recon;
CREATE DATABASE logistics_recon;
USE logistics_recon;

CREATE TABLE raw_logistics (
    month_val     VARCHAR(20),
    net_revenue   DECIMAL(18,2),
    total_cost    DECIMAL(18,2),
    km_traveled   DECIMAL(18,2),
    fuel          DECIMAL(18,2),
    maintenance   DECIMAL(18,2),
    fixed_costs   DECIMAL(18,2)
);
SET GLOBAL local_infile = 1;

SELECT COUNT(*) AS raw_rows FROM raw_logistics;

USE logistics_recon;
TRUNCATE TABLE raw_logistics;

INSERT INTO raw_logistics (month_val, net_revenue, total_cost, km_traveled, fuel, maintenance, fixed_costs) VALUES
('2018-01-01', 174192.78, 0, 0, 0, 0, 0),
('2018-02-01', 311166.62, 0, 0, 0, 0, 0),
('2018-03-01', 253121.02, 0, 0, 0, 0, 0),
('2018-04-01', 192484.73, 0, 0, 0, 0, 0),
('2018-05-01', 136370.90, 0, 0, 0, 0, 0),
('2018-06-01', 200710.74, 0, 0, 0, 0, 0),
('2018-07-01', 244624.96, 0, 0, 0, 0, 0),
('2018-08-01', 224129.95, 0, 0, 0, 0, 0),
('2018-09-01', 248536.52, 0, 0, 0, 0, 0),
('2018-10-01', 274320.98, 0, 0, 0, 0, 0),
('2018-11-01', 315045.60, 0, 0, 0, 0, 0),
('2018-12-01', 265556.15, 0, 0, 0, 0, 0),
('2019-01-01', 209141.96, 0, 0, 0, 0, 0),
('2019-02-01', 398529.73, 0, 0, 0, 0, 0),
('2019-03-01', 402743.13, 0, 0, 0, 0, 0),
('2019-04-01', 339867.13, 0, 0, 0, 0, 0),
('2019-05-01', 336598.11, 0, 0, 0, 0, 0),
('2019-06-01', 269187.10, 0, 0, 0, 0, 0),
('2019-07-01', 278110.29, 0, 0, 0, 0, 0),
('2019-08-01', 386585.29, 0, 0, 0, 0, 0);

DROP TABLE IF EXISTS clean_logistics;

CREATE TABLE clean_logistics AS
WITH deduped AS (
    SELECT
        STR_TO_DATE(CONCAT(LEFT(month_val, 7), '-01'), '%Y-%m-%d') AS month_date,
        COALESCE(net_revenue, 0) AS net_revenue,
        COALESCE(total_cost, 0)  AS total_cost,
        COALESCE(km_traveled, 0) AS km_traveled,
        COALESCE(fuel, 0)        AS fuel,
        COALESCE(maintenance, 0) AS maintenance,
        COALESCE(fixed_costs, 0) AS fixed_costs,
        ROW_NUMBER() OVER (
            PARTITION BY LEFT(month_val, 7)
            ORDER BY month_val DESC
        ) AS rn
    FROM raw_logistics
    WHERE month_val IS NOT NULL
),
monthly AS (
    SELECT
        month_date,
        SUM(net_revenue) AS net_revenue,
        SUM(total_cost)  AS total_cost,
        SUM(km_traveled) AS km_traveled,
        SUM(fuel)        AS fuel,
        SUM(maintenance) AS maintenance,
        SUM(fixed_costs) AS fixed_costs
    FROM deduped
    WHERE rn = 1
    GROUP BY month_date
)
SELECT
    DATE_FORMAT(month_date, '%Y-%m') AS month,
    ROUND(net_revenue, 2) AS net_revenue,
    ROUND(total_cost, 2)  AS total_cost,
    ROUND(net_revenue - total_cost, 2) AS margin,
    ROUND(km_traveled, 2) AS km_traveled,
    ROUND(total_cost / NULLIF(km_traveled, 0), 2) AS cost_per_km,
    ROUND(total_cost - (fuel + maintenance + fixed_costs), 2) AS cost_drift,
    CASE WHEN (net_revenue - total_cost) < 0 THEN 1 ELSE 0 END AS is_negative_margin,
    CASE
        WHEN km_traveled = LAG(km_traveled) OVER (ORDER BY month_date)
          OR km_traveled = LEAD(km_traveled) OVER (ORDER BY month_date)
        THEN 1 ELSE 0
    END AS is_km_plateau_candidate
FROM monthly
ORDER BY month;

SELECT * FROM clean_logistics;




