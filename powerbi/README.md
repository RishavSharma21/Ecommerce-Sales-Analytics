# Power BI Dashboard

This folder contains the starter files and steps for building the dashboard in Power BI Desktop.

## Before you start

1. Use the sample `data/ecommerce_sales.csv` included in this repository, or use another dataset you have permission to use.
2. Open Power BI Desktop.
3. Select **Get Data → Text/CSV** and choose the CSV from your local `data` folder.
4. Select **Transform Data** and check the data types:
   - Order_ID: Text
   - Order_Date: Date
   - Platform: Text
   - Customer_ID: Text
   - Product: Text
   - Price: Decimal Number
   - Quantity: Whole Number
   - Discount: Decimal Number
   - Revenue: Decimal Number
   - Country: Text
5. Rename the imported table to `ecommerce_sales`.
6. Use the DAX measures in `measures.dax`.
7. Build the report using the layout in `dashboard_layout.md`.

## Suggested report pages

- **Sales Overview:** total revenue, orders, units sold, average order value, monthly revenue trend and platform comparison.
- **Product & Country:** revenue by product, quantity by product and top countries by revenue.

Save the report as `Ecommerce_Sales_Dashboard.pbix` in this folder.

The `.pbix` report is not included in this repository. Create and save it from Power BI Desktop after importing the sample CSV.
