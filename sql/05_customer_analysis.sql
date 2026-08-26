-- ============================================
-- SUPPLY CHAIN ANALYTICS
-- DELIVERY AND SUPPLY CHAIN ANALYSIS
-- ============================================

-- 1) Sales by Customer Segment
SELECT
    customer_segment,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales
FROM public.supply_chain
GROUP BY customer_segment
ORDER BY total_sales DESC;

"customer_segment"	"total_customers"	"total_orders"	"total_sales"
"Consumer"	          10695	               34119	      19095790.16
"Corporate"	          6239	               19856	      11168406.84
"Home Office"	      3718	               11777	      6520538.02

-- 2) Profit by Customer Segment
SELECT
    customer_segment,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(benefit_per_order), 2) AS total_profit,
    ROUND(
        SUM(benefit_per_order) * 100.0
        / NULLIF(SUM(sales), 0),
        2
    ) AS profit_margin
FROM public.supply_chain
GROUP BY customer_segment
ORDER BY total_profit DESC;

"customer_segment"	"total_customers"	"total_sales"	"total_profit"	"profit_margin"
"Consumer"	          10695	             19095790.16	  2073487.67	 10.86
"Corporate"	          6239	             11168406.84	  1202574.96	 10.77
"Home Office"	      3718	             6520538.02	      690840.34	     10.59

-- 3) Top 10 Customers by Sales
SELECT
    customer_id,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(benefit_per_order), 2) AS total_profit
FROM public.supply_chain
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 10;

"customer_id"	"total_orders"	"total_sales"	"total_profit"
  791	            13	         10524.17	      -866.38
  9371	            11	         9299.03	      1346.58
  8766              11	         9296.14	      1495.16
  1657              11	         9223.71	      2196.92
  2641	            11	         9130.92	      2441.97
  1288              12	         9019.11	      403.11
  3710              14	         9019.10	      1055.13
  4249              13	         8918.85	      439.71
  5654              15	         8904.95	      1045.36
  5624              12	         8761.98	      1178.15

-- 4) Top 10 Customers by Profit
SELECT
    customer_id,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(benefit_per_order), 2) AS total_profit
FROM public.supply_chain
GROUP BY customer_id
ORDER BY total_profit DESC
LIMIT 10;

 "customer_id"	"total_orders"	"total_sales"	"total_profit"
    2641	        11	           9130.92	       2441.97
    1657	        11	           9223.71	       2196.92
    9833	        7	           6059.38	       1938.39
    2626	        7	           6274.36	       1928.57
    5004	        13	           8164.70	       1917.99
    3735	        8	           6019.33	       1906.36
    749	            12	           7649.38	       1855.15
    5560	        10	           6528.21	       1831.46
    10967	        8	           5734.41	       1822.33
    5053	        10	           7411.32	       1813.34

-- 5) Customer Order Frequency
SELECT
    customer_id,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales
FROM public.supply_chain
GROUP BY customer_id
ORDER BY total_orders DESC
LIMIT 10;

"customer_id"	"total_orders"	"total_sales"
    5654	        15	          8904.95
    10591	        14	          7889.05
    3710	        14	          9019.10
    12284	        14	          8258.62
    12431	        14	          8073.15
    5283	        14	          7475.32
    4116	        13	          7114.26
    1443	        13	          8150.13
    4249	        13	          8918.85
    1695	        13	          7469.26

-- 6) Average Order Value by Customer Segment
SELECT
    customer_segment,

    ROUND(
        SUM(sales) / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS average_order_value
FROM public.supply_chain
GROUP BY customer_segment
ORDER BY average_order_value DESC;

"customer_segment"	"average_order_value"
  "Corporate"	        562.47
  "Consumer"	        559.68
  "Home Office"	        553.67

-- 7) Customer Contribution to Total Sales
WITH customer_sales AS (

    SELECT
        customer_id,
        SUM(sales) AS total_sales

    FROM public.supply_chain

    GROUP BY customer_id
)

SELECT
    customer_id,

    ROUND(total_sales, 2) AS total_sales,

    ROUND(
        total_sales * 100.0 /
        SUM(total_sales) OVER (),
        2
    ) AS sales_contribution_percentage
FROM customer_sales
ORDER BY total_sales DESC
LIMIT 10;

"customer_id"	"total_sales"	"sales_contribution_percentage"
    791	          10524.17	        0.03
    9371	      9299.03	        0.03
    8766	      9296.14	        0.03
    1657	      9223.71	        0.03
    2641	      9130.92	        0.02
    1288	      9019.11	        0.02
    3710	      9019.10	        0.02
    4249	      8918.85	        0.02
    5654	      8904.95	        0.02
    5624	      8761.98	        0.02

-- 8) High-Value Customers
WITH customer_sales AS (

    SELECT
        customer_id,
        SUM(sales) AS total_sales

    FROM public.supply_chain

    GROUP BY customer_id
),
customer_average AS (

    SELECT
        AVG(total_sales) AS average_customer_sales

    FROM customer_sales
)
SELECT
    c.customer_id,
    ROUND(c.total_sales, 2) AS total_sales
FROM customer_sales c
CROSS JOIN customer_average a
WHERE c.total_sales > a.average_customer_sales
ORDER BY c.total_sales DESC;



-- 9) Customer Value Classification
WITH customer_sales AS (

    SELECT
        customer_id,
        SUM(sales) AS total_sales

    FROM public.supply_chain

    GROUP BY customer_id
)

SELECT
    customer_id,

    ROUND(total_sales, 2) AS total_sales,

    CASE
        WHEN total_sales >= 5000 THEN 'High Value'
        WHEN total_sales >= 2000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_value
FROM customer_sales
ORDER BY total_sales DESC;

-- 10) Count Customers by Value Segment
WITH customer_sales AS (

    SELECT
        customer_id,
        SUM(sales) AS total_sales

    FROM public.supply_chain

    GROUP BY customer_id
),

classified_customers AS (

    SELECT
        customer_id,

        CASE
            WHEN total_sales >= 5000 THEN 'High Value'
            WHEN total_sales >= 2000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS customer_value

    FROM customer_sales
)
SELECT
    customer_value,
    COUNT(*) AS total_customers
FROM classified_customers
GROUP BY customer_value
ORDER BY total_customers DESC;

"customer_value"	"total_customers"
    "Low Value"	        12417
    "Medium Value"	    7252
    "High Value"	    983

-- 11) Customer Segment × Delivery Risk
SELECT
    customer_segment,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(
        AVG(late_delivery_risk) * 100,
        2
    ) AS late_risk_rate
FROM public.supply_chain
GROUP BY customer_segment
ORDER BY late_risk_rate DESC;

"customer_segment"	"total_orders"	"late_risk_rate"
  "Home Office"	        11777	        55.07
  "Consumer"	        34119	        54.81
  "Corporate"	        19856	        54.72

-- 12) Final Customer Summary
SELECT
    customer_segment,

    COUNT(DISTINCT customer_id) AS total_customers,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(SUM(sales), 2) AS total_sales,

    ROUND(SUM(benefit_per_order), 2) AS total_profit,

    ROUND(
        SUM(benefit_per_order) * 100.0 /
        NULLIF(SUM(sales), 0),
        2
    ) AS profit_margin,

    ROUND(
        AVG(late_delivery_risk) * 100,
        2
    ) AS late_risk_rate
FROM public.supply_chain
GROUP BY customer_segment
ORDER BY total_sales DESC;

"customer_segment"	"total_customers"	"total_orders"	"total_sales"	"total_profit"	"profit_margin"	"late_risk_rate"
   "Consumer"	        10695	           34119	      19095790.16	   2073487.67	     10.86	        54.81
   "Corporate"	        6239	           19856	      11168406.84	   1202574.96	     10.77	        54.72
   "Home Office"  	    3718	           11777	      6520538.02	   690840.34	     10.59	        55.07