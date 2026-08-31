import pandas as pd

# Load cleaned data
df = pd.read_csv("../data/cleaned/retail_sales_cleaned.csv")

print("Dataset Shape:", df.shape)
print("\nColumns:")
print(df.columns.tolist())

print("\nFirst 5 Rows:")
print(df.head())

print("\nMissing Values:")
print(df.isnull().sum())

print("\nBasic Statistics:")
print(df.describe())

print("\nTotal Revenue:", df["total_amount"].sum())
print("Total Transactions:", len(df))
print("Total Units Sold:", df["quantity"].sum())
print("Average Transaction Value:", df["total_amount"].mean())
print("Total Customers:", df["customer_id"].nunique())

print("\nRevenue by Category:")
print(
    df.groupby("product_category")["total_amount"]
      .sum()
      .sort_values(ascending=False)
)

print("\nRevenue by Gender:")
print(
    df.groupby("gender")["total_amount"]
      .sum()
      .sort_values(ascending=False)
)
import matplotlib.pyplot as plt

# 1. Revenue by Product Category
category_revenue = df.groupby("product_category")["total_amount"].sum()

category_revenue.plot(kind="bar")
plt.title("Revenue by Product Category")
plt.xlabel("Product Category")
plt.ylabel("Revenue")
plt.tight_layout()
plt.show()


# 2. Revenue by Gender
gender_revenue = df.groupby("gender")["total_amount"].sum()

gender_revenue.plot(kind="bar")
plt.title("Revenue by Gender")
plt.xlabel("Gender")
plt.ylabel("Revenue")
plt.tight_layout()
plt.show()


# 3. Monthly Revenue
monthly_revenue = (
    df.groupby(["month", "month_name"])["total_amount"]
    .sum()
    .reset_index()
    .sort_values("month")
)

plt.plot(monthly_revenue["month_name"], monthly_revenue["total_amount"], marker="o")
plt.title("Monthly Revenue")
plt.xlabel("Month")
plt.ylabel("Revenue")
plt.xticks(rotation=45)
plt.tight_layout()
plt.show()


# 4. Revenue by Age Group
age_revenue = (
    df.groupby("age_group")["total_amount"]
    .sum()
    .sort_values(ascending=False)
)

age_revenue.plot(kind="bar")
plt.title("Revenue by Age Group")
plt.xlabel("Age Group")
plt.ylabel("Revenue")
plt.tight_layout()
plt.show()