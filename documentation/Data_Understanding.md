Project: Supply Chain Analytics Dashboard

Dataset Name:
DataCo Smart Supply Chain Dataset

Number of Rows:
180519

Number of Columns:
53

Missing Values:
• Customer Lname – 8
• Customer Zipcode – 3

Duplicate Rows:
0

Date Columns:
• order date (DateOrders)
• shipping date (DateOrders)

Numeric Columns (Examples):
• Days for shipping (real)
• Days for shipment (scheduled)
• Benefit per order
• Sales per customer
• Latitude
• Longitude
• Order Item Quantity
• Order Item Discount
• Order Item Discount Rate
• Order Item Product Price
• Product Price
• Order Item Profit Ratio
• Sales
• Product Card Id
• Customer Id
• Category Id
• Department Id
• Order Id

Categorical Columns (Examples):
• Type
• Delivery Status
• Late_delivery_risk
• Category Name
• Customer City
• Customer Country
• Customer Email
• Customer Fname
• Customer Lname
• Customer Segment
• Customer State
• Department Name
• Market
• Order City
• Order Country
• Order Region
• Order State
• Product Name
• Shipping Mode
• Product Status

Initial Observations:
1. The dataset contains 180,519 transaction records, making it suitable for business analytics.
2. Only two columns have missing values, and the missing count is negligible.
3. No duplicate rows are present.
4. The dataset contains sales, customer, product, shipping, supplier, and geographical information.
5. Date columns will need to be converted to datetime format.
6. Personally identifiable columns (Customer Email, Customer Password, Customer Street, etc.) are not useful for analysis and can be removed.
7. New calculated fields such as Delivery Time, Profit Margin, Order Month, Order Year, and Late Delivery Indicator can be created.
8. The dataset is suitable for SQL analysis and Power BI dashboard development.