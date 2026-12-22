import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

# Load dataset
df = pd.read_csv(
    "dataset/Sample - Superstore.csv",
    sep="\t",
    encoding="latin1"
)

# Display first 5 rows
print("\nFirst 5 Rows:")
print(df.head())

# Dataset shape
print("\nDataset Shape:")
print(df.shape)

# Column names
print("\nColumn Names:")
print(df.columns.tolist())

# Dataset information
print("\nDataset Information:")
df.info()

# Statistical summary
print("\nStatistical Summary:")
print(df.describe())

print("\nMissing Values:")
print(df.isnull().sum())

print("\nDuplicate Records:")
print(df.duplicated().sum())

print("\nStatistical Summary:")
print(df.describe())

print("\nNumerical Columns Summary:")
print(df[["Sales", "Quantity", "Discount", "Profit"]].describe())

print("\nSales by Category:")
print(df.groupby("Category")["Sales"].sum().sort_values(ascending=False))

print("\nProfit by Category:")
print(df.groupby("Category")["Profit"].sum().sort_values(ascending=False))

print("\nSales by Region:")
print(df.groupby("Region")["Sales"].sum().sort_values(ascending=False))

print("\nProfit by Region:")
print(df.groupby("Region")["Profit"].sum().sort_values(ascending=False))

print("\nTop 10 Products by Sales:")
print(
    df.groupby("Product Name")["Sales"]
    .sum()
    .sort_values(ascending=False)
    .head(10)
)

print("\nTop 10 Customers by Sales:")
print(
    df.groupby("Customer Name")["Sales"]
    .sum()
    .sort_values(ascending=False)
    .head(10)
)


print("\nSales by Segment:")
print(
    df.groupby("Segment")["Sales"]
    .sum()
    .sort_values(ascending=False)
)

print("\nProfit by Segment:")
print(
    df.groupby("Segment")["Profit"]
    .sum()
    .sort_values(ascending=False)
)


print("\nSales by Sub-Category:")
print(
    df.groupby("Sub-Category")["Sales"]
    .sum()
    .sort_values(ascending=False)
)
print("\nSales by Sub-Category:")
print(
    df.groupby("Sub-Category")["Sales"]
    .sum()
    .sort_values(ascending=False)
)

print("\nProfit by Sub-Category:")
print(
    df.groupby("Sub-Category")["Profit"]
    .sum()
    .sort_values(ascending=False)
)

print("\nAverage Profit by Discount:")
print(
    df.groupby("Discount")["Profit"]
    .mean()
    .sort_index()
)



# Sales by Category Visualization

category_sales = df.groupby("Category")["Sales"].sum()

plt.figure(figsize=(8, 5))
category_sales.plot(kind="bar")

plt.title("Sales by Category")
plt.xlabel("Category")
plt.ylabel("Total Sales")
plt.xticks(rotation=0)

plt.tight_layout()
plt.savefig("sales_by_category.png")
plt.show()


# Profit by Category Visualization

category_profit = df.groupby("Category")["Profit"].sum()

plt.figure(figsize=(8, 5))
category_profit.plot(kind="bar")

plt.title("Profit by Category")
plt.xlabel("Category")
plt.ylabel("Total Profit")
plt.xticks(rotation=0)

plt.tight_layout()
plt.savefig("profit_by_category.png")
plt.show()


# Sales by Region Visualization

region_sales = df.groupby("Region")["Sales"].sum()

plt.figure(figsize=(8, 5))
region_sales.plot(kind="bar")

plt.title("Sales by Region")
plt.xlabel("Region")
plt.ylabel("Total Sales")
plt.xticks(rotation=0)

plt.tight_layout()
plt.savefig("sales_by_region.png")
plt.show()


# Profit by Region Visualization

region_profit = df.groupby("Region")["Profit"].sum()

plt.figure(figsize=(8, 5))
region_profit.plot(kind="bar")

plt.title("Profit by Region")
plt.xlabel("Region")
plt.ylabel("Total Profit")
plt.xticks(rotation=0)

plt.tight_layout()
plt.savefig("profit_by_region.png")
plt.show()

# Top 10 Products by Sales Visualization

top_products = (
    df.groupby("Product Name")["Sales"]
    .sum()
    .sort_values(ascending=False)
    .head(10)
)

plt.figure(figsize=(12, 6))
top_products.sort_values().plot(kind="barh")

plt.title("Top 10 Products by Sales")
plt.xlabel("Total Sales")
plt.ylabel("Product Name")

plt.tight_layout()
plt.savefig("top_10_products.png")
plt.show()

# Sales by Segment Visualization

segment_sales = df.groupby("Segment")["Sales"].sum()

plt.figure(figsize=(8, 5))
segment_sales.plot(kind="bar")

plt.title("Sales by Customer Segment")
plt.xlabel("Customer Segment")
plt.ylabel("Total Sales")
plt.xticks(rotation=0)

plt.tight_layout()
plt.savefig("sales_by_segment.png")
plt.show()

# Profit by Segment Visualization

segment_profit = df.groupby("Segment")["Profit"].sum()

plt.figure(figsize=(8, 5))
segment_profit.plot(kind="bar")

plt.title("Profit by Customer Segment")
plt.xlabel("Customer Segment")
plt.ylabel("Total Profit")
plt.xticks(rotation=0)

plt.tight_layout()
plt.savefig("profit_by_segment.png")
plt.show()

# Discount vs Profit Visualization

plt.figure(figsize=(8, 5))

plt.scatter(df["Discount"], df["Profit"], alpha=0.5)

plt.title("Discount vs Profit")
plt.xlabel("Discount")
plt.ylabel("Profit")

plt.axhline(y=0, linestyle="--")

plt.tight_layout()
plt.savefig("discount_vs_profit.png")
plt.show()

# Monthly Sales Trend Visualization

df["Order Date"] = pd.to_datetime(df["Order Date"])

monthly_sales = (
    df.groupby(df["Order Date"].dt.to_period("M"))["Sales"]
    .sum()
)

plt.figure(figsize=(12, 5))

monthly_sales.index = monthly_sales.index.astype(str)
monthly_sales.plot(kind="line", marker="o")

plt.title("Monthly Sales Trend")
plt.xlabel("Month")
plt.ylabel("Total Sales")
plt.xticks(rotation=45)

plt.tight_layout()
plt.savefig("monthly_sales_trend.png")
plt.show()

# Monthly Profit Trend Visualization

df["Order Date"] = pd.to_datetime(
    df["Order Date"],
    errors="coerce"
)

monthly_profit = (
    df.groupby(df["Order Date"].dt.to_period("M"))["Profit"]
    .sum()
)

plt.figure(figsize=(12, 5))

monthly_profit.index = monthly_profit.index.astype(str)
monthly_profit.plot(kind="line", marker="o")

plt.title("Monthly Profit Trend")
plt.xlabel("Month")
plt.ylabel("Total Profit")
plt.xticks(rotation=45)

plt.axhline(y=0, linestyle="--")

plt.tight_layout()
plt.savefig("monthly_profit_trend.png")
plt.show()

df.to_csv("dataset/superstore_clean.csv", index=False)
print("Clean CSV file created successfully!")

df["Order Date"] = pd.to_datetime(df["Order Date"]).dt.strftime("%Y-%m-%d")
df["Ship Date"] = pd.to_datetime(df["Ship Date"]).dt.strftime("%Y-%m-%d")

df["Order Date"] = pd.to_datetime(df["Order Date"]).dt.strftime("%Y-%m-%d")
df["Ship Date"] = pd.to_datetime(df["Ship Date"]).dt.strftime("%Y-%m-%d")

df.to_csv("dataset/superstore_clean.csv", index=False)
print("Clean CSV file created successfully!")