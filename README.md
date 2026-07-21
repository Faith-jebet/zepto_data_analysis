# 🛒 Zepto SQL Data Analysis

---

## Overview
---

The goal is to simulate how actual data analysts in the **e-commerce** or **retail** industries work behind the scenes using SQL to:

- ✅ Set up a messy, real-world e-commerce inventory database
- ✅ Perform **Exploratory Data Analysis (EDA)** to explore product categories, availability, and pricing inconsistencies
- ✅ Implement **Data Cleaning** to handle null values, remove invalid entries, and convert pricing from paise to rupees
- ✅ Write business-driven SQL queries to derive insights around pricing, inventory, stock availability, revenue, and more

---

## Dataset
---

The dataset was sourced from **Kaggle** and was originally scraped from **Zepto's official product listings**. It mimics what you'd typically encounter in a real-world e-commerce inventory system.

Each row represents a unique **SKU (Stock Keeping Unit)** for a product.

Duplicate product names exist because the same product may appear multiple times in different package sizes, weights, discounts, or categories to improve visibility—exactly how real catalog data looks.

---

## 🧾 Columns
---

| Column | Description |
|---------|-------------|
| **sku_id** | Unique identifier for each product entry *(Synthetic Primary Key)* |
| **name** | Product name as it appears on the app |
| **category** | Product category like Fruits, Snacks, Beverages, etc. |
| **mrp** | Maximum Retail Price *(originally in paise, converted to ₹)* |
| **discountPercent** | Discount applied on MRP |
| **discountedSellingPrice** | Final price after discount *(also converted to ₹)* |
| **availableQuantity** | Units available in inventory |
| **weightInGms** | Product weight in grams |
| **outOfStock** | Boolean flag indicating stock availability |
| **quantity** | Number of units per package *(mixed with grams for loose produce)* |

---

# 🔧 Project Workflow

---

### 1️⃣ Database & Table Creation
---

We start by creating a SQL table with appropriate data types.

```sql
CREATE TABLE zepto (
    sku_id SERIAL PRIMARY KEY,
    category VARCHAR(120),
    name VARCHAR(150) NOT NULL,
    mrp NUMERIC(8,2),
    discountPercent NUMERIC(5,2),
    availableQuantity INTEGER,
    discountedSellingPrice NUMERIC(8,2),
    weightInGms INTEGER,
    outOfStock BOOLEAN,
    quantity INTEGER
);
```

---

### 2️⃣ Data Import
---

Loaded the CSV using **pgAdmin's Import** feature.

If you're unable to use the import feature, use:

```sql
\copy zepto(category,name,mrp,discountPercent,availableQuantity,
discountedSellingPrice,weightInGms,outOfStock,quantity)
FROM 'data/zepto_v2.csv'
WITH (
FORMAT csv,
HEADER true,
DELIMITER ',',
QUOTE '"',
ENCODING 'UTF8'
);
```

> **Note**
>
> Faced UTF-8 encoding issues, which were fixed by saving the CSV file using **CSV UTF-8** format.

---

### 3️⃣ 🔍 Data Exploration
---

Performed the following exploratory analysis:

- 📊 Counted the total number of records in the dataset
- 👀 Viewed a sample of the dataset to understand its structure
- ❓ Checked for null values across all columns
- 🏷 Identified distinct product categories
- 📦 Compared in-stock vs out-of-stock product counts
- 🔄 Detected products appearing multiple times as different SKUs

---

### 4️⃣ 🧹 Data Cleaning
---

Cleaning steps performed:

- ✅ Identified and removed rows where **MRP** or **Discounted Selling Price** was zero
- ✅ Converted **MRP** and **Discounted Selling Price** from **paise to rupees** for consistency and readability

---

### 5️⃣ 📊 Business Insights
---

Generated business insights including:

- 💰 Top 10 best-value products based on discount percentage
- 🚫 High-MRP products currently out of stock
- 📈 Estimated potential revenue for each product category
- 💎 Expensive products *(MRP > ₹500)* with minimal discount
- 🏆 Top 5 categories offering the highest average discounts
- ⚖ Calculated price per gram to identify value-for-money products
- 📦 Grouped products into **Low**, **Medium**, and **Bulk** weight categories
- 🚚 Measured total inventory weight per product category

---

## 🛠️ How to Use This Project
---

### Clone the repository

```bash
git clone https://github.com/amlanmohanty/zepto-data-analysis.git
cd zepto-SQL-data-analysis
```

---

### Open

```text
zepto_SQL_data_analysis.sql
```

This file contains:

- 📄 Table creation
- 🔍 Data exploration
- 🧹 Data cleaning
- 📊 SQL business analysis

---

### Run the Project

1. Load the dataset into **pgAdmin** or any PostgreSQL client.
2. Create a new PostgreSQL database.
3. Run the SQL script.
4. Import the dataset.
5. If necessary, convert the CSV to **UTF-8** format before importing.

---
