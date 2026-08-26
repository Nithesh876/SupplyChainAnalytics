# Supply Chain Analytics — Final Insights

# 1. Executive Summary
 The Supply Chain Analytics project analyzes 180,519 order-item records
 to understand sales, profitability, customer behavior, product performance,
 and delivery efficiency.

  # Key KPIs
   - Total Orders: 65,752
   - Total Customers: 20,652
   - Total Products: 118
   - Total Sales: $36,784,735.01
   - Total Profit: $3,966,902.97
   - Average Order Value: $559.45
   - Average Actual Delivery Days: 3.50
   - Average Scheduled Delivery Days: 2.93
   - Average Delivery Gap: 0.57 days
   - Late Delivery Rate: 57.28%

# 2. Sales Insights
   - Consumer customers generated the highest sales contribution at approximately $19.10M.
   - Corporate customers generated approximately $11.17M in sales.
   - Home Office customers generated approximately $6.52M in sales.
   - Total sales across the dataset were approximately $36.78M.
   - Market-level analysis was used to identify differences in sales contribution.
   - Product and category analysis was used to identify high-performing products and categories.

# 3. Profit Insights
   - Total profit was approximately $3.97M.
   - Consumer customers generated the highest total profit at approximately $2.07M.
   - Corporate customers generated approximately $1.20M in profit.
   - Home Office customers generated approximately $0.69M in profit.
   - Overall profit margin was approximately 10.8%.

# 4. Delivery Insights
   - 57.28% of orders were classified as late.
   - 24.02% of orders were classified as early.
   - 18.70% of orders were classified as on time.
   - Average actual delivery time was 3.50 days.
   - Average scheduled delivery time was 2.93 days.
   - The average delivery gap was 0.57 days.
   - First Class had the highest late-delivery risk at 95.32%.
   - Second Class had a late-delivery risk of 76.63%.
   - Same Day had a late-delivery risk of 45.74%.
   - Standard Class had the lowest late-delivery risk at 38.07%.

# 5. Customer Insights
   - Consumer customers represent the largest sales and profit contribution.
   - Corporate customers provide the second-highest sales and profit contribution.
   - Home Office customers contribute the lowest sales and profit among the three customer segments.
   - Customer-level analysis was used to identify high-value customers based on sales contribution.

# 6. Product Insights
   - Product-level analysis was performed to identify the highest-selling products.
   - A Top 10 Products by Sales analysis was created in Power BI.
   - Product category analysis was used to compare sales and profitability across categories.
   - The dashboard allows users to filter product performance by market, shipping mode, year, and category.

# 7. Business Recommendations
   
   # i) Investigate First Class Delivery Performance
   - First Class has a substantially higher late-delivery risk than the other shipping modes. 
   - The organization should investigate the causes of delays within this shipping mode, including carrier performance, fulfillment processing, and transportation bottlenecks.

   # ii) Reduce the Delivery Gap
   - Actual delivery takes an average of 0.57 days longer than scheduled delivery.
   - Operations teams should identify the stages responsible for this delay and improve delivery-time estimation and fulfillment processes.

   # iii) Improve Delivery Reliability
   - Since 57.28% of orders are classified as late, delivery reliability should be treated as a major operational improvement area.

   # iv) Prioritize High-Value Customers
   - High-value customers identified through sales analysis can be prioritized for improved service levels and proactive delivery monitoring.

   # v) Focus on High-Performing Customer Segments
   - Consumer customers generate the highest sales and profit contribution.
   - Customer strategies should therefore focus on retaining these customers while developing opportunities in Corporate and Home Office segments.

   # vi) Monitor Regional Delivery Performance
   - Regional late-delivery analysis should be used to identify locations with higher operational risk and investigate region-specific causes of delay.

# 8. Conclusion
   
   - The Supply Chain Analytics project combines data cleaning, feature engineering, PostgreSQL-based analysis, and Power BI visualization to evaluate sales, profitability, customer behavior, product performance, and delivery operations.

   - The analysis shows strong overall sales performance but also highlights delivery reliability as a major area for improvement. In particular, the 57.28% late-delivery rate and significant variation in delivery risk across shipping modes provide clear opportunities for operational improvement.

   - The resulting Power BI dashboard provides an interactive way for business users to monitor key performance indicators and investigate sales and delivery performance across different customer, product, market, and shipping dimensions.