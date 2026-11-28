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

This repository includes a small **synthetic sample dataset (30 rows)** so you can run the Python and SQL examples. It is for practice and demonstration; it is not the original project's 5,000-row dataset. The columns represent order date, platform, customer, product, price, quantity, discount, revenue and country.

For your own analysis, you can replace it with a dataset you have permission to use at:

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

First run `sql/create_table.sql` in MySQL Workbench, then import `data/ecommerce_sales.csv` into the `ecommerce_sales` table. After that, run `sql/sales_analysis.sql`.

## Power BI

Power BI is included for the dashboard part of this project. The report plan covers two pages: **Sales Overview** (revenue, orders, average order value and monthly trends) and **Product & Country Analysis** (product performance and country-wise revenue). The DAX measures and page layout are available in the `powerbi/` folder.

## Notes

- Revenue is analysed; profit is not calculated because the dataset does not contain product cost.
- Each customer ID appears once in the dataset version I checked, so repeat-purchase analysis is not meaningful for it.
- This is a learning project. The Python script and SQL examples in this repository are written as a simple, independent implementation.

## Reference

The project idea and dataset structure were studied from [E-Commerce Sales Analytics by Deepak Kumar Sah](https://github.com/deepak-kumar-sah/E-Commerce-Sales-Analytics). The sample CSV in this repository was generated for practice. The original repository is credited for the project idea and dataset structure; its source code and dataset have not been copied here.
