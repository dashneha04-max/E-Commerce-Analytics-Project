import pandas as pd

# Load dataset
data = pd.read_csv("../dataset/ecommerce_sales.csv")

# Display first 5 rows
print("E-Commerce Sales Data")
print(data.head())

# Total sales
data["Total_Sales"] = data["Quantity"] * data["Price"]

print("\nTotal Sales:")
print(data["Total_Sales"].sum())

# Sales by city
print("\nSales by City:")
print(data.groupby("City")["Total_Sales"].sum())
