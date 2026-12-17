# My Footwear Shop: Sales Analysis

Sales analysis for a footwear retailer that sells in stores, on a website and through a mobile app. Python is used for cleaning, SQL for the business questions and Power BI for the dashboard.

The data is dummy data created for this project.

![Workflow](images/workflow.png)

## Questions

- How are revenue and profit moving?
- Which categories, brands and sizes matter most?
- What do discounts cost in margin?
- Why do orders come back?

## What the data shows

| Net revenue | Profit margin | Orders | Customers | Return rate |
|---|---|---|---|---|
| ₹1.44 crore | 38.4% | 6,000 | 1,823 | 7.7% |

- Revenue for Jan–Nov 2026 is 11.4% above the same period in 2025.
- Running and Sneakers are the two largest categories.
- Margin drops from 44.5% at full price to 20.3% at 30% off.
- Online orders are returned 12.5% of the time (3.4% in store), mostly because of size or fit.

## Dashboard

Screenshots are from the web version, which follows the same layout as the Power BI report.

![Overview](images/1_overview.png)
![Products](images/2_products.png)
![Customers](images/3_customers.png)
![Returns](images/4_returns.png)

## Repository

| File | Contents |
|---|---|
| `footwear_sales_raw.csv` | Raw data, 6,032 rows |
| `footwear_sales_clean.csv` | Cleaned data, 6,000 rows |
| `Footwear_Sales_Analysis.ipynb` | Cleaning, exploration, database load |
| `footwear_queries.sql` | 10 business questions (PostgreSQL) |
| `PowerBI_Dashboard/` | Power BI project (`Footwear_Shop.pbip`) |
| `Web_Dashboard/index.html` | Browser version of the dashboard |
| `Business Problem Document.pdf` | Problem statement |
| `Footwear Sales Report.pdf` | Findings, recommendations, SQL results |
| `Footwear-Sales-Review.pptx` | Presentation |

## Running it

**Python**

```bash
pip install -r requirements.txt
jupyter notebook Footwear_Sales_Analysis.ipynb
```

The notebook uses SQLite unless `DB_URL` is set.

**SQL**

Create a PostgreSQL database called `footwear_shop`, set `DB_URL`, run the notebook, then run `footwear_queries.sql`.

```bash
export DB_URL="postgresql+psycopg2://postgres:password@localhost:5432/footwear_shop"
```

In Windows PowerShell use `$env:DB_URL="..."`.

**Power BI**

1. Open `PowerBI_Dashboard/Footwear_Shop.pbip` in a recent version of Power BI Desktop.
2. Click Refresh. The data is stored in the model, so no connection setup is needed.
3. Ctrl+click the page buttons in Desktop.

If the project does not open, enable the *Power BI Project* and *PBIR* options under File → Options → Preview features.

## Licence

MIT
