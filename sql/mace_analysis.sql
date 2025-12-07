/* ============================================================
   PROJECT: Mobile Mechanic Business Analysis
   ANALYST: Jason Summers
   DB:      mace_analysis
   PURPOSE: Understand profitability, service mix, travel impact,
            customer value, vehicle patterns, and seasonality.
============================================================ */

/* ============================================================
   SECTION 0: Quick sanity checks
   - Row counts
   - Date range
   - Basic schema validation
============================================================ */

-- Total rows in each table
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'repair_orders' AS table_name, COUNT(*) AS row_count FROM repair_orders
UNION ALL
SELECT 'services_reference' AS table_name, COUNT(*) AS row_count FROM services_reference;

-- Repair orders date range + total ROs
SELECT 
    MIN(date) AS start_date,
    MAX(date) AS end_date,
    COUNT(*) AS total_ros
FROM repair_orders;

-- Check a small sample of repair orders
SELECT *
FROM repair_orders
ORDER BY date
LIMIT 20;

-- Check a small sample of customers
SELECT *
FROM customers
LIMIT 20;


/* ============================================================
   SECTION 1: Service Mix & Volume
   - What services are most common?
   - Where does most of the labor revenue/profit come from?
============================================================ */

-- 1A. Most common services (by job count)
SELECT 
    service_type,
    COUNT(*) AS jobs,
    SUM(labor_hours_billed) AS total_labor_hours
FROM repair_orders
GROUP BY service_type
ORDER BY jobs DESC;

-- 1B. Service volume + labor + profit
SELECT 
    service_type,
    COUNT(*) AS jobs,
    SUM(labor_revenue) AS total_labor_revenue,
    SUM(total_revenue) AS total_revenue,
    SUM(profit) AS total_profit,
    AVG(profit_margin) AS avg_profit_margin
FROM repair_orders
GROUP BY service_type
ORDER BY total_profit DESC;


/* ============================================================
   SECTION 2: Profitability by Service
   - Which services are most profitable?
   - Which have high volume but low margin?
============================================================ */

-- 2A. Profitability ranking by service
SELECT 
    service_type,
    SUM(total_revenue) AS total_revenue,
    SUM(total_cost) AS total_cost,
    SUM(profit) AS total_profit,
    AVG(profit_margin) AS avg_profit_margin,
    COUNT(*) AS jobs
FROM repair_orders
GROUP BY service_type
ORDER BY total_profit DESC;

-- 2B. Low margin services (avg margin under 40%)
SELECT 
    service_type,
    COUNT(*) AS jobs,
    SUM(profit) AS total_profit,
    AVG(profit_margin) AS avg_profit_margin
FROM repair_orders
GROUP BY service_type
HAVING AVG(profit_margin) < 0.40
ORDER BY avg_profit_margin ASC;


/* ============================================================
   SECTION 3: Travel Impact
   - Does distance reduce profit / margin?
   - Are far jobs still worth it?
============================================================ */

-- 3A. Profit by distance band
SELECT 
    CASE 
        WHEN travel_miles = 0 THEN '0 miles (drop-off)'
        WHEN travel_miles <= 5 THEN '1-5 miles'
        WHEN travel_miles <= 10 THEN '6-10 miles'
        ELSE '11-15 miles'
    END AS distance_band,
    COUNT(*) AS jobs,
    AVG(profit) AS avg_profit,
    AVG(profit_margin) AS avg_profit_margin
FROM repair_orders
GROUP BY distance_band
ORDER BY distance_band;

-- 3B. Distance distribution (just to see how many jobs at each exact mileage)
SELECT 
    travel_miles,
    COUNT(*) AS jobs,
    AVG(profit) AS avg_profit
FROM repair_orders
GROUP BY travel_miles
ORDER BY travel_miles;


/* ============================================================
   SECTION 4: Customer Behavior & Value
   - How do High / Medium / One-time customers differ?
   - Where does most profit come from?
============================================================ */

-- 4A. Jobs and profit by customer_type
SELECT 
    c.customer_type,
    COUNT(r.ro_id) AS jobs,
    SUM(r.total_revenue) AS total_revenue,
    SUM(r.profit) AS total_profit,
    AVG(r.profit) AS avg_profit_per_job
FROM customers c
JOIN repair_orders r
    ON c.customer_id = r.customer_id
GROUP BY c.customer_type
ORDER BY total_profit DESC;

-- 4B. Top 10 customers by total profit (potential "VIP" list)
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.city,
    COUNT(r.ro_id) AS jobs,
    SUM(r.total_revenue) AS total_revenue,
    SUM(r.profit) AS total_profit,
    AVG(r.profit) AS avg_profit_per_job
FROM customers c
JOIN repair_orders r
    ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.city
ORDER BY total_profit DESC
LIMIT 10;


/* ============================================================
   SECTION 5: Vehicle Insights
   - Are some makes more profitable?
   - Are premium brands (BMW/Mercedes) different?
============================================================ */

-- 5A. Profit by vehicle make
SELECT 
    c.vehicle_make,
    COUNT(r.ro_id) AS jobs,
    SUM(r.total_revenue) AS total_revenue,
    SUM(r.profit) AS total_profit,
    AVG(r.profit) AS avg_profit_per_job
FROM customers c
JOIN repair_orders r
    ON c.customer_id = r.customer_id
GROUP BY c.vehicle_make
ORDER BY total_profit DESC;

-- 5B. Compare premium vs non-premium
SELECT 
    CASE 
        WHEN c.vehicle_make IN ('BMW', 'Mercedes') THEN 'Premium'
        ELSE 'Non-premium'
    END AS segment,
    COUNT(r.ro_id) AS jobs,
    SUM(r.total_revenue) AS total_revenue,
    SUM(r.profit) AS total_profit,
    AVG(r.profit) AS avg_profit_per_job,
    AVG(r.profit_margin) AS avg_profit_margin
FROM customers c
JOIN repair_orders r
    ON c.customer_id = r.customer_id
GROUP BY segment;


/* ============================================================
   SECTION 6: Seasonality
   - Which months are busiest / most profitable?
============================================================ */

-- 6A. Monthly revenue & profit
SELECT 
    DATE_TRUNC('month', date)::DATE AS month,
    COUNT(*) AS jobs,
    SUM(total_revenue) AS total_revenue,
    SUM(profit) AS total_profit,
    AVG(profit) AS avg_profit_per_job
FROM repair_orders
GROUP BY month
ORDER BY month;

-- 6B. Monthly breakdown by category (e.g., AC vs other)
SELECT 
    DATE_TRUNC('month', date)::DATE AS month,
    category,
    COUNT(*) AS jobs,
    SUM(total_revenue) AS total_revenue,
    SUM(profit) AS total_profit
FROM repair_orders
GROUP BY month, category
ORDER BY month, category;


/* ============================================================
   SECTION 7: High-Level KPIs Snapshot
   - Quick one-query overview for dashboards / storytelling
============================================================ */

SELECT 
    COUNT(*) AS total_jobs,
    SUM(total_revenue) AS total_revenue,
    SUM(profit) AS total_profit,
    AVG(profit) AS avg_profit_per_job,
    AVG(profit_margin) AS avg_profit_margin,
    SUM(labor_hours_billed) AS total_labor_hours,
    SUM(labor_revenue) AS total_labor_revenue
FROM repair_orders;

/* ============================================================
   END OF SCRIPT
============================================================ */