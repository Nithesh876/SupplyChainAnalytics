-- ============================================
-- SUPPLY CHAIN ANALYTICS
-- BASIC KPI ANALYSIS
-- ============================================

-- 1) Total Sales = 36784735.01
SELECT
    ROUND(SUM(sales), 2) AS total_sales
FROM public.supply_chain;


-- 2) Total Profit = 3966902.97
SELECT
    ROUND(SUM(benefit_per_order), 2) AS total_profit
FROM public.supply_chain;


-- 3) Total Orders = 65752
SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM public.supply_chain;

-- 4) Total Customers = 20652
SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM public.supply_chain;

-- 5) Total Products = 118
SELECT
    COUNT(DISTINCT product_id) AS total_products
FROM public.supply_chain;

-- 6) Average Order Value = 559.45
SELECT
    ROUND(
        SUM(sales) / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM public.supply_chain;

-- 7) Average Actual Delivery Time = 3.50
SELECT
    ROUND(AVG(actual_delivery_days), 2)
        AS average_actual_delivery_days
FROM public.supply_chain;

-- 8) Average Scheduled Delivery Time = 2.93
SELECT
    ROUND(AVG(scheduled_delivery_days), 2)
        AS average_scheduled_delivery_days
FROM public.supply_chain;

-- 9) Average Delivery Gap = 0.57
SELECT
    ROUND(AVG(delivery_difference), 2)
        AS average_delivery_difference
FROM public.supply_chain;


-- KPI Query 
SELECT
    COUNT(DISTINCT order_id) AS total_orders,

    COUNT(DISTINCT customer_id) AS total_customers,

    COUNT(DISTINCT product_id) AS total_products,

    ROUND(SUM(sales), 2) AS total_sales,

    ROUND(SUM(benefit_per_order), 2) AS total_profit,

    ROUND(
        SUM(sales) / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value,

    ROUND(AVG(actual_delivery_days), 2)
        AS avg_actual_delivery_days,

    ROUND(AVG(scheduled_delivery_days), 2)
        AS avg_scheduled_delivery_days,

    ROUND(AVG(delivery_difference), 2)
        AS avg_delivery_gap

FROM public.supply_chain;

-- KPI Query results:
Total Orders: 65752
Total Customers: 20652
Total Products: 118
Total Sales: 36784735.01    
Total Profit: 3966902.97
Average Order Value: 559.45
Average Actual Delivery Days: 3.50
Average Scheduled Delivery Days: 2.93
Average Delivery Gap: 0.57