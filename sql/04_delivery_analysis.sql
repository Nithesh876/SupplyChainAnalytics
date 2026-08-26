-- ============================================
-- SUPPLY CHAIN ANALYTICS
-- DELIVERY AND SUPPLY CHAIN ANALYSIS
-- ============================================

-- 1) Overall Delivery Performance
SELECT
    delivery_performance,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM public.supply_chain
GROUP BY delivery_performance
ORDER BY total_orders DESC;

"delivery_performance"	"total_orders"	"percentage"
"Late"	                  103400	      57.28
"Early"	                  43366           24.02
"On Time"	              33753	          18.70

-- 2) Late Delivery Risk
SELECT
    late_delivery_risk,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM public.supply_chain
GROUP BY late_delivery_risk
ORDER BY late_delivery_risk DESC;

"late_delivery_risk"	"total_orders"	"percentage"
   1	                   98977	     54.83
   0	                   81542 	     45.17

-- 3) Delivery Performance by Shipping Mode
SELECT
    shipping_mode,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(late_delivery_risk) * 100,
        2
    ) AS late_risk_rate

FROM public.supply_chain
GROUP BY shipping_mode
ORDER BY late_risk_rate DESC;

"shipping_mode"	  "total_orders"	"late_risk_rate"
"First Class"	    27814	            95.32
"Second Class"	    35216	            76.63
"Same Day"	        9737	            45.74
"Standard Class"	107752	            38.07

-- 4) Delivery Risk by Market
SELECT
    market,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(late_delivery_risk) * 100,
        2
    ) AS late_risk_rate
FROM public.supply_chain
GROUP BY market
ORDER BY late_risk_rate DESC;

"market"	     "total_orders"	   "late_risk_rate"
"Europe"	       50252	         55.21
"Pacific Asia"	   41260	         55.05
"USCA"	           25799	         54.80
"Africa"	       11614	         54.59
"LATAM"	           51594	         54.36

-- 5) Delivery Risk by Region
SELECT
    order_region,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(late_delivery_risk) * 100,
        2
    ) AS late_risk_rate
FROM public.supply_chain
GROUP BY order_region
ORDER BY late_risk_rate DESC;

 "order_region"	    "total_orders"	"late_risk_rate"
"Central Africa"	  1677	            57.96
"South Asia"	      7731	            56.27
"East Africa"	      1852	            55.94
"Western Europe"	  27109	            55.85
"South of  USA "	  4045	            55.77
"East of USA"	      6915	            55.66
"Eastern Europe"	  3920	            55.66
"Southeast Asia"	  9539	            55.53
"Central Asia"	      553	            55.33
"West Asia"	          6009	            55.28
"US Center "	      5887	            55.24
"Central America"	  28341	            54.75
"North Africa"	      3232	            54.52
"Southern Europe"	  9431	            54.38
"Eastern Asia"	      7280	            54.33
"South America"	      14935	            54.31
"Northern Europe"	  9792	            54.04
"Oceania"	          10148	            54.02
"West of USA "	      7993	            53.96
"Southern Africa"	  1157	            53.33
"Caribbean"	          8318	            53.08
"West Africa"	      3696	            52.84
"Canada"	          959	            48.80

-- 6) Actual vs Scheduled Delivery by Shipping Mode
SELECT
    shipping_mode,

    ROUND(AVG(actual_delivery_days), 2)
        AS avg_actual_days,

    ROUND(AVG(scheduled_delivery_days), 2)
        AS avg_scheduled_days,

    ROUND(AVG(delivery_difference), 2)
        AS avg_delivery_gap
FROM public.supply_chain
GROUP BY shipping_mode
ORDER BY avg_delivery_gap DESC;

"shipping_mode"	    "avg_actual_days"	"avg_scheduled_days"	"avg_delivery_gap"
"Second Class"	      3.99	                2.00	                1.99
"First Class"	      2.00	                1.00	                1.00
"Same Day"	          0.48	                0.00	                0.48
"Standard Class"	  4.00	                4.00	                0.00

-- 7) Delivery Performance by Category
SELECT
    category_name,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(late_delivery_risk) * 100,
        2
    ) AS late_risk_rate
FROM public.supply_chain
GROUP BY category_name
ORDER BY late_risk_rate DESC;

"category_name"	            "total_orders"	    "late_risk_rate"
"Golf Bags & Carts"	            61	                68.85
"Lacrosse"	                    343	                60.06
"Pet Supplies"	                492	                58.94
"Cameras "	                    592	                58.11
"Strength Training"	            111	                57.66
"As Seen on  TV!"	            68	                57.35
"Music"	                        434	                57.14
"Accessories"	                1780	            56.97
"Fitness Accessories"	        309	                56.96
"Books "	                    405	                56.54
"Women's Clothing"	            650	                56.46
"Boxing & MMA"	                423	                56.26
"Golf Gloves"	                1070	            56.26
"Hunting & Shooting"	        440	                56.14
"Electronics"	                3156	            56.08
"Crafts"	                    484	                55.99
"Health and Beauty"	            362	                55.80
"Garden"	                    484	                55.79
"Tennis & Racquet"	            328	                55.79
"Trade-In"	                    974	                55.65
"Golf Shoes"	                524	                55.53
"Sporting Goods"	            357	                55.46
"Girls' Apparel"	            1201	            55.29
"Basketball"	                67	                55.22
"Consumer Electronics"	        431	                55.22
"Baseball & Softball"	        632	                55.22
"Shop By Sport"	                10984	            55.15
"Toys"	                        529	                55.01
"Cleats"	                    24551	            54.97
"Fishing"	                    17325	            54.93
"Water Sports"	                15540	            54.81
"Indoor/Outdoor Games"	        19298	            54.75
"Golf Balls"	                1475	            54.58
"Women's Apparel"	            21035	            54.56
"Camping & Hiking"	            13729	            54.53
"Cardio Equipment"	            12487	            54.50
"Men's Footwear"	            22246	            54.49
"Soccer"	                    138	                54.35
"Men's Clothing"	            208	                54.33
"Video Games"	                838	                54.30
"DVDs"	                        483	                53.62
"Women's Golf Clubs"	        181	                53.59
"Hockey"	                    614	                53.58
"Kids' Golf Clubs"	            384	                53.39
"Children's Clothing"	        652	                53.37
"Baby "	                        207	                52.66
"CDs "	                        271	                52.03
"Golf Apparel"	                441	                51.93
"Computers"	                    442	                50.68
"Men's Golf Clubs"	            283	                47.70

-- 8) Delivery Risk by Order Status
SELECT
    order_status,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(late_delivery_risk) * 100,
        2
    ) AS late_risk_rate

FROM public.supply_chain
GROUP BY order_status
ORDER BY late_risk_rate DESC;

"order_status"	   "total_orders"	"late_risk_rate"
"PENDING"	        20227	            57.90
"PENDING_PAYMENT"	39832	            57.55
"COMPLETE"	        59491	            57.49
"PAYMENT_REVIEW"	1893	            57.16
"PROCESSING"	    21902	            57.09
"CLOSED"	        19616	            56.63
"ON_HOLD"	        9804	            55.59
"SUSPECTED_FRAUD"	4062	            0.00
"CANCELED"	        3692	            0.00

-- 9) Monthly Late Delivery Risk
SELECT
    DATE_TRUNC('month', order_date) AS order_month,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(late_delivery_risk) * 100,
        2
    ) AS late_risk_rate
FROM public.supply_chain
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY order_month;

"order_month"	       "total_orders"	"late_risk_rate"
"2015-01-01 00:00:00"	5322	            54.11
"2015-02-01 00:00:00"	4729	            54.85
"2015-03-01 00:00:00"	5362	            54.76
"2015-04-01 00:00:00"	5126	            53.84
"2015-05-01 00:00:00"	5357	            55.09
"2015-06-01 00:00:00"	5134	            54.11
"2015-07-01 00:00:00"	5299	            55.46
"2015-08-01 00:00:00"	5273	            55.68
"2015-09-01 00:00:00"	5140	            56.69
"2015-10-01 00:00:00"	5302	            54.81
"2015-11-01 00:00:00"	5235	            54.27
"2015-12-01 00:00:00"	5371	            54.68
"2016-01-01 00:00:00"	5317	            55.58
"2016-02-01 00:00:00"	4894	            54.15
"2016-03-01 00:00:00"	5210	            55.76
"2016-04-01 00:00:00"	5097	            55.23
"2016-05-01 00:00:00"	5302	            55.66
"2016-06-01 00:00:00"	5054	            56.85
"2016-07-01 00:00:00"	5305	            51.93
"2016-08-01 00:00:00"	5334	            55.27
"2016-09-01 00:00:00"	5160	            54.98
"2016-10-01 00:00:00"	5398	            54.78
"2016-11-01 00:00:00"	5210	            54.63
"2016-12-01 00:00:00"	5269	            56.06
"2017-01-01 00:00:00"	5217	            53.61
"2017-02-01 00:00:00"	4906	            54.67
"2017-03-01 00:00:00"	5347	            55.26
"2017-04-01 00:00:00"	5212	            53.78
"2017-05-01 00:00:00"	5317	            53.47
"2017-06-01 00:00:00"	4951	            53.50
"2017-07-01 00:00:00"	5318	            54.78
"2017-08-01 00:00:00"	5305	            56.44
"2017-09-01 00:00:00"	5189	            54.23
"2017-10-01 00:00:00"	2255	            53.66
"2017-11-01 00:00:00"	2055	            55.09
"2017-12-01 00:00:00"	2124	            55.18
"2018-01-01 00:00:00"	2123	            56.29

-- 10) Delivery Gap by Market
SELECT
    market,

    ROUND(AVG(actual_delivery_days), 2)
        AS avg_actual_days,

    ROUND(AVG(scheduled_delivery_days), 2)
        AS avg_scheduled_days,

    ROUND(AVG(delivery_difference), 2)
        AS avg_delivery_gap
FROM public.supply_chain
GROUP BY market
ORDER BY avg_delivery_gap DESC;

"market"	    "avg_actual_days"	"avg_scheduled_days"	"avg_delivery_gap"
"Europe"	      3.49	               2.92	                    0.57
"Pacific Asia"	  3.50	               2.93	                    0.57
"USCA"	          3.48	               2.92	                    0.57
"Africa"	      3.51	               2.95	                    0.56
"LATAM"	          3.51	               2.95	                    0.56

-- 11) Final Delivery Risk Summary
SELECT
    shipping_mode,

    COUNT(*) AS total_orders,

    ROUND(AVG(actual_delivery_days), 2)
        AS avg_actual_days,

    ROUND(AVG(scheduled_delivery_days), 2)
        AS avg_scheduled_days,

    ROUND(AVG(delivery_difference), 2)
        AS avg_delivery_gap,

    ROUND(AVG(late_delivery_risk) * 100, 2)
        AS late_risk_rate
FROM public.supply_chain
GROUP BY shipping_mode
ORDER BY late_risk_rate DESC;

"shipping_mode"	    "total_orders"	"avg_actual_days"	"avg_scheduled_days"	"avg_delivery_gap"	"late_risk_rate"
"First Class"	     27814	            2.00	            1.00	                1.00	            95.32
"Second Class"	     35216	            3.99	            2.00	                1.99	            76.63
"Same Day"	         9737	            0.48	            0.00	                0.48	            45.74
"Standard Class"	 107752	            4.00	            4.00	                0.00	            38.07