"""Simple e-commerce sales analysis using Pandas."""

from pathlib import Path

import matplotlib.pyplot as plt
import pandas as pd


PROJECT_FOLDER = Path(__file__).resolve().parent.parent
DATA_FILE = PROJECT_FOLDER / "data" / "ecommerce_sales.csv"
OUTPUT_FOLDER = PROJECT_FOLDER / "output"


def main():
    if not DATA_FILE.exists():
        print("Dataset not found.")
        print("Add ecommerce_sales.csv to the data folder and run again.")
        return

    df = pd.read_csv(DATA_FILE)

    # Convert the order date into a date format.
    df["Order_Date"] = pd.to_datetime(df["Order_Date"], errors="coerce")

    # Basic checks.
    print("Dataset shape:", df.shape)
    print("\nMissing values:")
    print(df.isnull().sum())
    print("\nDuplicate rows:", df.duplicated().sum())

    # Overall sales.
    print("\nTotal revenue:", round(df["Revenue"].sum(), 2))
    print("Total quantity sold:", int(df["Quantity"].sum()))
    print("Number of orders:", df["Order_ID"].nunique())

    # Revenue by platform.
    platform_sales = (
        df.groupby("Platform")["Revenue"]
        .sum()
        .sort_values(ascending=False)
    )
    print("\nRevenue by platform:")
    print(platform_sales)

    # Revenue by product.
    product_sales = (
        df.groupby("Product")["Revenue"]
        .sum()
        .sort_values(ascending=False)
    )
    print("\nRevenue by product:")
    print(product_sales)

    # Monthly revenue.
    df["Month"] = df["Order_Date"].dt.to_period("M").astype(str)
    monthly_sales = df.groupby("Month")["Revenue"].sum().sort_index()
    print("\nMonthly revenue:")
    print(monthly_sales)

    OUTPUT_FOLDER.mkdir(exist_ok=True)
    monthly_sales.plot(kind="line", marker="o", figsize=(10, 5))
    plt.title("Monthly Revenue")
    plt.xlabel("Month")
    plt.ylabel("Revenue")
    plt.xticks(rotation=45)
    plt.tight_layout()

    chart_file = OUTPUT_FOLDER / "monthly_revenue.png"
    plt.savefig(chart_file)
    plt.close()

    print("\nChart saved to:", chart_file)


if __name__ == "__main__":
    main()
