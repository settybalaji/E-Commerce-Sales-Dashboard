
import pandas as pd
import matplotlib.pyplot as plt
import os

# Create output folder
os.makedirs("outputs", exist_ok=True)

# Load sales dataset
df = pd.read_csv("ecommerce_sales.csv")

# Convert date column
df["Order_Date"] = pd.to_datetime(df["Order_Date"])

# Display basic information
print("\n===== E-COMMERCE SALES ANALYSIS =====")
print("\nFirst 5 records:")
print(df.head())

print("\n===== KEY PERFORMANCE INDICATORS =====")
print("Total Revenue:", round(df["Revenue"].sum(), 2))
print("Total Profit:", round(df["Profit"].sum(), 2))
print("Total Orders:", df["Order_ID"].nunique())
print("Total Units Sold:", df["Quantity"].sum())

# Monthly sales analysis
df["YearMonth"] = df["Order_Date"].dt.to_period("M").astype(str)
monthly = df.groupby("YearMonth")[["Revenue", "Profit"]].sum()

print("\n===== MONTHLY SALES =====")
print(monthly)

monthly.to_csv("outputs/monthly_sales.csv")

# Monthly revenue chart
monthly["Revenue"].plot(kind="line", marker="o", figsize=(10, 5))
plt.title("Monthly Revenue")
plt.xlabel("Month")
plt.ylabel("Revenue")
plt.xticks(rotation=45)
plt.tight_layout()
plt.savefig("outputs/monthly_revenue.png")
plt.close()

# Category performance
category = df.groupby("Category")[["Revenue", "Profit", "Quantity"]].sum()

print("\n===== CATEGORY PERFORMANCE =====")
print(category)

category.to_csv("outputs/category_performance.csv")

# Category revenue chart
category["Revenue"].plot(kind="bar", figsize=(9, 5))
plt.title("Revenue by Category")
plt.xlabel("Category")
plt.ylabel("Revenue")
plt.tight_layout()
plt.savefig("outputs/category_revenue.png")
plt.close()

# Region profit chart
region = df.groupby("Region")["Profit"].sum()

region.plot(kind="bar", figsize=(9, 5))
plt.title("Profit by Region")
plt.xlabel("Region")
plt.ylabel("Profit")
plt.tight_layout()
plt.savefig("outputs/region_profit.png")
plt.close()

print("\nAnalysis completed successfully!")
print("Check the outputs folder for reports and charts.")
