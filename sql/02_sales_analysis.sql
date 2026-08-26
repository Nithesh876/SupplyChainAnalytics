-- ============================================
-- SUPPLY CHAIN ANALYTICS
-- SALES ANALYSIS
-- ============================================

-- 1) Sales by Category
SELECT
    category_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM public.supply_chain
GROUP BY category_name
ORDER BY total_sales DESC;

"category_name"	            "total_sales"
"Fishing"	                 6929653.69
"Cleats"	                 4431942.78
"Camping & Hiking"	         4118425.57
"Cardio Equipment"	         3694843.20
"Women's Apparel"	         3147800.00
"Water Sports"	             3113844.68
"Men's Footwear"	         2891757.66
"Indoor/Outdoor Games"	     2888993.91
"Shop By Sport"	             1309522.04
"Computers"	                 663000.00
"Electronics"	             371034.64
"Cameras "	                 267607.69
"Garden"	                 257768.73
"Children's Clothing"	     232829.20
"Crafts"	                 223356.33
"Girls' Apparel"	         151706.20
"Women's Clothing"	         140283.00
"Accessories"	             133671.51
"Sporting Goods"	         117006.75
"Golf Gloves"	             116695.39
"Music"	                     113122.10
"Consumer Electronics"	     108991.28
"Golf Shoes"	             107998.00
"Health and Beauty"	         106080.48
"Kids' Golf Clubs"	         98797.58
"Baseball & Softball"	     94057.15
"Boxing & MMA"	             85205.41
"DVDs"	                     79395.54
"Golf Balls"	             77098.16
"Trade-In"	                 68721.78
"Hunting & Shooting"	     56848.42
"Strength Training"	         54895.53
"Hockey"	                 48360.73
"Men's Golf Clubs"	         47035.80
"Tennis & Racquet"	         44585.09
"Women's Golf Clubs"	     44545.97
"Men's Clothing"	         43856.80
"Pet Supplies"	             41524.80
"Lacrosse"	                 39464.79
"Fitness Accessories"	     35601.44
"Golf Apparel"	             34969.75
"Video Games"	             33310.50
"Basketball"	             27099.33
"Soccer"	                 26477.05
"As Seen on  TV!"	         20597.94
"Books "	                 12587.40
"Baby "	                     12229.56
"Golf Bags & Carts"	         10369.39
"Toys"	                     6104.66
"CDs "	                     3059.59

-- 2) Top 10 Products by Sales
SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM public.supply_chain
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

"product_name"	                                    "total_sales"
"Field & Stream Sportsman 16 Gun Fire Safe"	         6929653.69
"Perfect Fitness Perfect Rip Deck"	                 4421143.14
"Diamondback Women's Serene Classic Comfort Bi"	     4118425.57
"Nike Men's Free 5.0+ Running Shoe"	                 3667633.20
"Nike Men's Dri-FIT Victory Golf Polo"	             3147800.00
"Pelican Sunstream 100 Kayak"	                     3099845.09
"Nike Men's CJ Elite 2 TD Football Cleat"	         2891757.66
"O'Brien Men's Neoprene Life Vest"	                 2888993.91
"Under Armour Girls' Toddler Spine Surge Runni"	     1269082.67
"Dell Laptop"	                                     663000.00

-- 3) Sales by Market
SELECT
    market,
    ROUND(SUM(sales), 2) AS total_sales
FROM public.supply_chain
GROUP BY market
ORDER BY total_sales DESC;

"market"	    "total_sales"
"Europe"	     10872396.80
"LATAM"	         10277612.84
"Pacific Asia"	 8273743.74
"USCA"	         5066528.71
"Africa"	     2294452.93

-- 4) Sales by Customer Segment
SELECT
    customer_segment,
    ROUND(SUM(sales), 2) AS total_sales
FROM public.supply_chain
GROUP BY customer_segment
ORDER BY total_sales DESC;

"customer_segment"	"total_sales"
"Consumer"	          19095790.16
"Corporate"	          11168406.84
"Home Office"	      6520538.02

-- 5) Sales by Year
SELECT
    order_year,
    ROUND(SUM(sales), 2) AS total_sales
FROM public.supply_chain
GROUP BY order_year
ORDER BY order_year;

"order_year"	"total_sales"
2015	         12340831.43
2016	         12303817.32
2017	         11808436.14
2018	         331650.12

-- 6) Monthly Sales Trend
SELECT
    DATE_TRUNC('month', order_date) AS sales_month,
    ROUND(SUM(sales), 2) AS total_sales
FROM public.supply_chain
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY sales_month;

"sales_month"	        "total_sales"
"2015-01-01 00:00:00"	1051590.08
"2015-02-01 00:00:00"	927009.90
"2015-03-01 00:00:00"	1051253.69
"2015-04-01 00:00:00"	1014463.28
"2015-05-01 00:00:00"	1050478.44
"2015-06-01 00:00:00"	1024006.17
"2015-07-01 00:00:00"	1038081.19
"2015-08-01 00:00:00"	1029494.69
"2015-09-01 00:00:00"	1018338.60
"2015-10-01 00:00:00"	1049154.27
"2015-11-01 00:00:00"	1029120.24
"2015-12-01 00:00:00"	1057840.88
"2016-01-01 00:00:00"	1046308.25
"2016-02-01 00:00:00"	968542.85
"2016-03-01 00:00:00"	1025853.12
"2016-04-01 00:00:00"	1001211.58
"2016-05-01 00:00:00"	1029400.20
"2016-06-01 00:00:00"	1003059.55
"2016-07-01 00:00:00"	1045715.62
"2016-08-01 00:00:00"	1048200.25
"2016-09-01 00:00:00"	1002397.04
"2016-10-01 00:00:00"	1048130.55
"2016-11-01 00:00:00"	1047590.14
"2016-12-01 00:00:00"	1037408.17
"2017-01-01 00:00:00"	1029698.02
"2017-02-01 00:00:00"	992534.90
"2017-03-01 00:00:00"	1048004.78
"2017-04-01 00:00:00"	1038321.62
"2017-05-01 00:00:00"	1105485.32
"2017-06-01 00:00:00"	1032086.49
"2017-07-01 00:00:00"	1104373.36
"2017-08-01 00:00:00"	1109337.17
"2017-09-01 00:00:00"	1143775.11
"2017-10-01 00:00:00"	1073994.17
"2017-11-01 00:00:00"	626914.38
"2017-12-01 00:00:00"	503910.82
"2018-01-01 00:00:00"	331650.12

-- 7) Sales by Region
SELECT
    order_region,
    ROUND(SUM(sales), 2) AS total_sales
FROM public.supply_chain
GROUP BY order_region
ORDER BY total_sales DESC;

"order_region"	   "total_sales"
"Western Europe"	5894380.77
"Central America"	5665712.10
"South America"	    2960881.41
"Northern Europe"	2155830.65
"Southern Europe"	2047918.82
"Oceania"	        2016654.20
"Southeast Asia"	1932495.57
"Caribbean"	        1651019.33
"West of USA "	    1571415.96
"South Asia"	    1553680.92
"Eastern Asia"	    1486401.34
"East of USA"	    1371111.99
"West Asia"	        1174671.78
"US Center "	    1151355.77
"South of  USA "	785783.95
"Eastern Europe"	774266.57
"West Africa"	    727951.19
"North Africa"	    634752.22
"East Africa"	    376234.90
"Central Africa"	327263.02
"Southern Africa"	228251.59
"Canada"	        186861.04
"Central Asia"	    109839.93