
**Portfolio Project — Retail Inventory & Sales Dashboard (SuperStoreDB)

## Project Overview

This project is a Supply Chain Analytics portfolio project built using SQL Server, Excel, and Power Query.  

The goal of the project was to simulate a real-world retail supply chain workflow by taking a raw retail dataset, loading it into SQL Server, cleaning and transforming the data, performing analytical SQL queries, and then building an executive dashboard in Excel.

The project focuses on key supply chain and business metrics such as:

- Total Sales
- Total Profit
- Inventory Turnover
- Average Delivery Time
- Safety Stock
- Reorder Points
- Reorder Alerts

It also includes interactive reporting through Pivot Tables, and Charts

---

# Project Objectives
The main objectives of this project were to:

- Import a large retail dataset into SQL Server Management Studio (SSMS)
- Clean and standardize raw order data using SQL
- Create a reusable clean SQL view for reporting
- Connect Excel directly to SQL Server using Power Query
- Add supply chain planning calculations such as:
  - Average Daily Demand
  - Safety Stock
  - Reorder Point
  - Reorder Alerts
  - Inventory Turnover
- Build an executive dashboard in Excel
- Organize the full project in a professional GitHub repository

---

# Tools Used

## SQL Server / SSMS
Used for:
- creating the database
- importing raw CSV data
- cleaning raw data
- creating reusable SQL views
- running analytical queries

## Excel
Used for:
- additional calculations
- Pivot Tables
- KPI cards
- charts
- executive dashboard design

## Power Query
Used for:
- connecting Excel to SQL Server
- loading the clean SQL view into Excel
- additional transformations where needed
- refreshing the dashboard from the SQL source

## GitHub
Used for:
- project organization
- version control
- showcasing SQL scripts, dashboard files, and screenshots

---

# Dataset
This project uses a **retail order dataset** containing order-level sales and shipping data.  
The dataset includes fields such as:

- Order ID
- Order Date
- Ship Date
- Customer ID / Customer Name
- Product ID / Product Name
- Category / Sub-Category
- Sales
- Quantity
- Profit
- Shipping Cost
- Region
- Market
- Order Priority

The dataset was imported into SQL Server and used as the foundation for all cleaning, analysis, and dashboard work.

---

# Project Workflow

## 1) Data Import into SQL Server
The raw retail CSV file was imported into **SQL Server** and stored in a retail orders table.

### SQL tasks completed:
- Created the project database
- Imported the CSV file into SQL Server
- Validated column structure and data types
- Explored the dataset with initial SQL queries

---

## 2) SQL Data Cleaning
The raw imported table contained text fields, numeric fields stored as text, and values that needed standardization.  
To solve this, the project used SQL cleaning queries and then created a clean reporting view.

### Cleaning work included:
- trimming extra spaces with `LTRIM(RTRIM())`
- standardizing text fields
- converting raw text dates into SQL date format
- converting sales, profit, quantity, and shipping cost into numeric data types
- handling blank categories / text inconsistencies
- creating a clean SQL view for reporting

### Main SQL reporting view:
sql
vw_CleanRetailOrders
````

This clean view is the primary source used in Excel and Power Query.

---

## 3) SQL Analytics

Before building the dashboard, analytical SQL queries were written to answer common supply chain and business questions.

### Example analyses:

* Top products by sales
* Sales by category
* Profit by region
* Monthly sales trend
* Average delivery time

These queries helped validate the data and also demonstrate SQL reporting skills.

---
4) Excel + Power Query Integration

Excel was connected directly to SQL Server using **Power Query**.

Connection workflow:

* Excel → Data → Get Data → From SQL Server
* Connected to the `superstoreDB` database
* Imported the `vw_CleanretailDB` SQL view
* Loaded the cleaned data into Excel for reporting and dashboard development

This setup makes the project refreshable: if the SQL data changes, the Excel dashboard can be updated through refresh.

---

## 5) Supply Chain Calculations

Additional inventory planning and supply chain metrics were built in Excel on top of the cleaned SQL data.

### Calculations included:

* **Average Daily Demand**
* **Lead Time**
* **Safety Stock**
* **Reorder Point**
* **Reorder Alert**
* **COGS**
* **Inventory Turnover**

### Example formulas used

#### Average Daily Demand

```excel
=Quantity/30
```

#### Safety Stock

```excel
=Average Daily Demand * Lead Time
```

#### Reorder Point

```excel
=(Average Daily Demand * Lead Time) + Safety Stock
```

#### Reorder Alert

```excel
=IF(CurrentInventory<=ReorderPoint,"ORDER NOW","Inventory OK")
```

#### COGS

For this project, COGS was estimated from sales and profit:

```excel
=Sales - Profit
```

#### Inventory Turnover

```excel
=COGS / CurrentInventory
```

> Note: Because this is a portfolio dataset rather than a live ERP inventory system, some inventory-related values such as Current Inventory and replenishment assumptions were created for simulation purposes.

---

# Dashboard Overview

An executive dashboard was built in Excel to summarize business performance and supply chain metrics.

## KPI Cards

The dashboard includes the following KPI cards:

* **Total Sales**
* **Total Profit**
* **Inventory Turnover**
* **Average Delivery Time**
* **Safety Stock**
* **Reorder Alerts**

## Dashboard Charts

The dashboard includes the following charts:

* **Sales by Category**
* **Monthly Sales Trend**
* **Inventory by Category**
* **Reorder Alerts**
* **Regional Profit**

## Dashboard Filters / Slicers

Interactive slicers were added for:

* **Region**
* **Category**
* **Year**

This allows the dashboard user to filter the results dynamically and analyze performance across different segments of the business.

---

# Key Business Questions Answered

This project helps answer questions such as:

* Which product categories generate the highest sales?
* Which regions are the most profitable?
* How are sales trending month over month?
* How long does it take to deliver customer orders on average?
* Which inventory items are approaching reorder levels?
* How much safety stock is required based on demand and lead time assumptions?
* How efficiently is inventory being turned over?

---

# Repository Structure

```text
SCMPortfolio01superstoreDB/
│
├── Data/
│   └── RetailOrders_SuperStore.csv
│
├── SQL/
|	|---> SQL DB Analytics
|		|--> AvaerageDeliveryTimeSQL.sql
|		|--> Monthly Sales.sql
|		|--> ProfitByRegion.sql
|		|--> SalesbyCategory.sql
|		|--> TOP 10 Products By sales.sql
|       |---> SuperStoreDB SQL
|		|--> CleaningQueries1.sql
|		|--> CleaningQueries2.sql
|		|--> CleaningQueries3.sql
|		|--> CleaningQueries4.sql
|		|--> CleaningQueries5.sql
|		|--> CleaningQueries6.sql
|	 	|--> CleanViewSuperstoreDB.sql
|		|--> CreatingDatabase.sql
│   
│
├── Excel/
│   └── CleanViewDataset SuperstoreDB.xlsx
│
├── Images/
|	|--> 1.JPG
|	|--> 2.JPG
|	|--> 3.JPG
|	|--> 4.JPG
|	|--> 5.JPG
|	|--> WORKFLOW.JPG
│
└── README.md
```

---


# Author

**[Nimath Gomes]**
Supply Chain / Analytics Portfolio Project

````

---

