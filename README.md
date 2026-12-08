# Customer Segmentation for an Online Retailer

> Work in progress: Week 1 of 4

## Project question
Who are this retailer's customers, and how should the business treat each group differently?

## Dataset
- **Source:** [Online Retail II](https://archive.ics.uci.edu/dataset/502/online+retail+ii), UCI Machine Learning Repository
- **What it is:** transactions from a UK-based online gift retailer, Dec 2009 – Dec 2011
- **Size:** 1067371 rows · 53628 invoices · 5942 customers · 5305 products · 43 countries
- **Date range:** 2009-12-01 to 2011-12-09

| Column | Meaning |
|---|---|
| invoice | Order number, all products bought in one purchase share it. Starts with "C" if the order was cancelled (refund) |
| stockcode | Product code, usually 5 digits, sometimes with a letter for variants. Letter-only codes are non-products | 
| description | Product name, some have extra spaces and some are missing |
| quantity | Number of the product on this line, negative for cancellations and stock adjustments |
| invoicedate | Date and time of the order |
| price | Price per unit in £ |
| customer_id | Unique customer number, missing for some rows (guest or unknown customers) |
| country | country where the customer lives |

## Tools
SQL (SQLite) · Python (pandas, scikit-learn) · Power BI

## Project structure
```
├── data/        # raw data and database (not uploaded, see Dataset above to download)
├── sql/         # SQL queries for exploration, cleaning and RFM
├── notebooks/   # Python analysis and clustering
├── load_data.py # loads the Excel file into SQLite
└── README.md
```

## How to run
1. Download `online_retail_II.xlsx` from the link above into `data/`
2. `pip install pandas openpyxl`
3. `python load_data.py`

## Data quality issues found
-missing customer_id 243,007 rows (22.8%); negative quantity without C 3,457; missing description 4,382; non-product codes 62 codes.


## Key findings
-Removing the non-product codes cut total revenue from £20.97M to £20.11M, so about £860k (4%) was postage and fees.

-I found that two top-10 products came from orders that were cancelled within minutes.


## Recommendations
-filtering out cancellations isn't the same as subtracting them. To get true revenue, need to net them: count sales as positive and cancellations as negative.
