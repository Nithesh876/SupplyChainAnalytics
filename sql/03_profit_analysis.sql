-- ============================================
-- SUPPLY CHAIN ANALYTICS
-- PROFIT ANALYSIS
-- ============================================

-- 1) Profit by Category
SELECT
    category_name,
    ROUND(SUM(benefit_per_order), 2) AS total_profit
FROM public.supply_chain
GROUP BY category_name
ORDER BY total_profit DESC;

"category_name"	          "total_profit"
"Fishing"	                756220.77
"Cleats"	                494636.92
"Camping & Hiking"	        427455.57
"Cardio Equipment"	        383011.10
"Women's Apparel"	        350421.03
"Water Sports"	            325146.96
"Indoor/Outdoor Games"	    318451.43
"Men's Footwear"	        311902.82
"Shop By Sport"	            129813.96
"Computers"	                69656.81
"Electronics"	            40891.38
"Garden"	                33443.01
"Cameras "	                30289.80
"Children's Clothing"	    27178.10
"Crafts"	                25531.17
"Women's Clothing"	        19102.85
"Girls' Apparel"	        17288.57
"Accessories"	            16643.52
"Music"	                    14436.32
"Consumer Electronics"	    13223.40
"Golf Gloves"	            12975.49
"Baseball & Softball"	    12762.13
"Sporting Goods"	        12518.61
"Golf Shoes"	            12406.07
"Health and Beauty"	        9493.63
"Kids' Golf Clubs"	        9045.84
"Boxing & MMA"	            8641.37
"Golf Balls"	            8342.67
"Trade-In"	                7915.37
"DVDs"	                    6655.43
"Hunting & Shooting"	    5980.00
"Tennis & Racquet"	        5747.98
"Men's Golf Clubs"	        5517.99
"Hockey"	                5397.43
"Fitness Accessories"	    5258.39
"Women's Golf Clubs"	    5028.64
"Lacrosse"	                4364.29
"Soccer"	                3901.95
"Pet Supplies"	            3589.26
"Golf Apparel"	            3496.31
"Video Games"	            2717.52
"Men's Clothing"	        2006.04
"Basketball"	            1845.67
"Golf Bags & Carts"	        1810.07
"Baby "	                    1525.03
"Toys"	                    900.71
"Books "	                883.01
"As Seen on  TV!"	        714.43
"CDs "	                    383.85
"Strength Training"	        332.31

-- 2) Profit by Market
SELECT
    market,
    ROUND(SUM(benefit_per_order), 2) AS total_profit
FROM public.supply_chain
GROUP BY market
ORDER BY total_profit DESC;

"market"	    "total_profit"
"Europe"	      1169442.96
"LATAM"	          1123321.61
"Pacific Asia"	  857753.44
"USCA"	          564313.78
"Africa"	      252071.18

-- 3) Profit by Customer Segment
SELECT
    customer_segment,
    ROUND(SUM(benefit_per_order), 2) AS total_profit
FROM public.supply_chain
GROUP BY customer_segment
ORDER BY total_profit DESC;

"customer_segment"	"total_profit"
"Consumer"	         2073487.67
"Corporate"	         1202574.96
"Home Office"	     690840.34

-- 4) Profit Margin by Customer Segment
SELECT
    customer_segment,

    ROUND(SUM(sales), 2) AS total_sales,

    ROUND(SUM(benefit_per_order), 2) AS total_profit,

    ROUND(
        SUM(benefit_per_order) * 100.0
        / NULLIF(SUM(sales), 0),
        2
    ) AS profit_margin

FROM public.supply_chain

GROUP BY customer_segment

ORDER BY profit_margin DESC;

"customer_segment"	    "total_sales"	"total_profit"	"profit_margin"
"Consumer"	             19095790.16	  2073487.67	  10.86
"Corporate"	             11168406.84	  1202574.96	  10.77
"Home Office"	         6520538.02	      690840.34	      10.59

-- 5) Product Profitability
SELECT
    product_name,

    ROUND(SUM(sales), 2) AS total_sales,

    ROUND(SUM(benefit_per_order), 2) AS total_profit,

    ROUND(
        SUM(benefit_per_order) * 100.0
        / NULLIF(SUM(sales), 0),
        2
    ) AS profit_margin

FROM public.supply_chain
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

"product_name"	                                    "total_sales"  "total_profit"  "profit_margin"
"Field & Stream Sportsman 16 Gun Fire Safe"	          6929653.69	756220.77	     10.91
"Perfect Fitness Perfect Rip Deck"	                  4421143.14	493828.30	     11.17
"Diamondback Women's Serene Classic Comfort Bi"	      4118425.57	427455.57	     10.38
"Nike Men's Free 5.0+ Running Shoe"	                  3667633.20	379915.82	     10.36
"Nike Men's Dri-FIT Victory Golf Polo"	              3147800.00	350421.03	     11.13
"Pelican Sunstream 100 Kayak"	                      3099845.09	324076.37	     10.45
"O'Brien Men's Neoprene Life Vest"	                  2888993.91	318451.43	     11.02
"Nike Men's CJ Elite 2 TD Football Cleat"	          2891757.66	311902.82	     10.79
"Under Armour Girls' Toddler Spine Surge Runni"	      1269082.67	126278.51	     9.95
"Dell Laptop"	                                      663000.00	    69656.81	     10.51

-- 6) High Sales but Low Profit
WITH product_performance AS (

    SELECT
        product_name,

        SUM(sales) AS total_sales,

        SUM(benefit_per_order) AS total_profit,

        SUM(benefit_per_order) * 100.0
            / NULLIF(SUM(sales), 0) AS profit_margin

    FROM public.supply_chain

    GROUP BY product_name
)

SELECT
    product_name,

    ROUND(total_sales, 2) AS total_sales,

    ROUND(total_profit, 2) AS total_profit,

    ROUND(profit_margin, 2) AS profit_margin

FROM product_performance

WHERE total_sales >
      (
          SELECT AVG(total_sales)
          FROM product_performance
      )

AND profit_margin <
    (
        SELECT AVG(profit_margin)
        FROM product_performance
    )
ORDER BY total_sales DESC;

"product_name"	                                 "total_sales"	    "total_profit"	    "profit_margin"
"Diamondback Women's Serene Classic Comfort Bi"	  4118425.57	      427455.57	          10.38
"Nike Men's Free 5.0+ Running Shoe"	              3667633.20	      379915.82        	  10.36
"Pelican Sunstream 100 Kayak"	                  3099845.09	      324076.37        	  10.45
"Under Armour Girls' Toddler Spine Surge Runni"	  1269082.67	      126278.51	          9.95
"Dell Laptop"	                                  663000.00	          69656.81	          10.51