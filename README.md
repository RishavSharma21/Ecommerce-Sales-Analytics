# Ecommerce Sales Analysis

A beginner-friendly e-commerce sales analysis project using Python, Pandas, SQL and Power BI.

## About the project

This project looks at e-commerce order data to understand sales performance. It answers simple questions such as:

- How much revenue did each platform generate?
- Which products sold the most?
- How did revenue change month by month?
- Which countries had the highest sales?

## Tools used

- **Python** – to analyse the sales data.
- **Pandas** – to read and work with the data in tables.
- **Matplotlib** – to create charts.
- **MySQL** – to write SQL queries and summarise sales.
- **Power BI** – for the sales dashboard.

## Dataset

The original project I studied uses an e-commerce dataset with 5,000 order records and columns for order date, platform, customer, product, price, quantity, discount, revenue and country.

The dataset file is not included in this repository because the original repository did not provide a data-reuse licence. To run the Python analysis, place a permitted copy of the CSV at:

`data/ecommerce_sales.csv`

The CSV should contain these columns:

`Order_ID, Order_Date, Platform, Customer_ID, Product, Price, Quantity, Discount, Revenue, Country`

## Run the Python analysis

1. Install Python.
2. Install the required packages:

```bash
pip install -r requirements.txt
```

3. Add the CSV file to the `data` folder.
4. Run:

```bash
python src/analysis.py
```

The script prints basic sales summaries and saves a monthly revenue chart in the `output` folder.

## SQL

Open `sql/sales_analysis.sql` in MySQL Workbench after creating a table named `ecommerce_sales` with the columns used in the queries.

## Power BI

Power BI is included for the dashboard part of this project. The report plan covers two pages: **Sales Overview** (revenue, orders, average order value and monthly trends) and **Product & Country Analysis** (product performance and country-wise revenue). The DAX measures and page layout are available in the `powerbi/` folder.

## Notes

- Revenue is analysed; profit is not calculated because the dataset does not contain product cost.
- Each customer ID appears once in the dataset version I checked, so repeat-purchase analysis is not meaningful for it.
- This is a learning project. The Python script and SQL examples in this repository are written as a simple, independent implementation.

## Reference

The project idea and dataset structure were studied from [E-Commerce Sales Analytics by Deepak Kumar Sah](https://github.com/deepak-kumar-sah/E-Commerce-Sales-Analytics). The original repository did not include a licence file, so its source code and dataset have not been copied here.
