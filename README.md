# E-Commerce Sales Data Analysis

A beginner-friendly Data Analyst portfolio project using **Python, SQL and Power BI**. The project explores a two-year e-commerce sales dataset and answers practical business questions about revenue, profit, products, categories, regions and sales channels.

> **Dataset note:** The included 1,200-row dataset is synthetic (created for learning and portfolio practice). It is not real company/customer data. State this clearly when presenting the project.

## Business Problem
An online retailer wants to understand what drives sales and profit so the business can make better decisions about products, regions, discounts and sales channels.

## Tools
- Python: pandas, matplotlib
- SQL: PostgreSQL-compatible queries
- Power BI: interactive dashboard (build using the supplied CSV)
- GitHub: version control and project documentation

## Project Structure
```text
Ecommerce_Sales_Analysis/
├── data/
│   └── ecommerce_sales.csv
├── python/
│   └── analyze_sales.py
├── sql/
│   └── analysis_queries.sql
├── powerbi/
│   └── POWER_BI_GUIDE.md
├── outputs/                 # generated summary CSV files
├── images/                  # generated charts
├── requirements.txt
└── README.md
```

## Dataset Dictionary
| Column | Meaning |
|---|---|
| Order_ID | Unique order identifier |
| Order_Date | Date of order |
| Customer_ID | Synthetic customer identifier |
| Product | Product name |
| Category | Product category |
| Region | Sales region |
| Sales_Channel | Website, Mobile App or Marketplace |
| Quantity | Units in the order |
| Unit_Price | Price per unit before discount |
| Discount | Discount rate (e.g. 0.10 = 10%) |
| Revenue | Net sales after discount |
| Cost | Estimated cost of goods |
| Profit | Revenue minus cost |

## Run the Python Analysis
1. Install Python 3.10 or newer.
2. Open a terminal in this project folder.
3. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```
4. Run:
   ```bash
   python python/analyze_sales.py
   ```
5. Check the generated CSV summaries in `outputs/` and charts in `images/`.

## SQL Practice
Import `data/ecommerce_sales.csv` into PostgreSQL as a table named `ecommerce_sales`. Then open `sql/analysis_queries.sql` and run the queries. The queries cover KPIs, monthly trends, category and regional performance, top products, sales channels, repeat customers and discount bands.

## Power BI Dashboard
Follow `powerbi/POWER_BI_GUIDE.md` to import the CSV and create an interactive report. Save your finished Power BI file as `powerbi/ecommerce_sales_dashboard.pbix` and export a screenshot to `images/dashboard_screenshot.png`.

## Business Questions
1. What are total revenue, profit, orders and units sold?
2. Which category and product generate the most revenue?
3. Which region contributes the most profit?
4. How does revenue change month by month?
5. Which sales channel contributes the most revenue?
6. Do higher discounts appear alongside lower average profit?
7. Which customers place repeat orders?

## Suggested Portfolio Insights
Run the analysis first, then write 3-5 evidence-based findings here. Example format:
- **Finding:** [What the data shows, with a number or comparison.]
- **Business implication:** [Why it matters.]
- **Recommendation:** [A practical action.]

Do not copy example claims without checking your own analysis outputs.

## Resume Bullet (edit after completing the dashboard)
"Analysed 1,200 synthetic e-commerce order records using Python, SQL and Power BI; cleaned and explored sales data, developed KPI and product/region performance summaries, and designed an interactive dashboard to communicate business insights."

## Next Improvements
- Add year-over-year growth measures.
- Build customer RFM segments.
- Add drill-through pages and date/category slicers in Power BI.
- Compare discount levels with profit margin.
- Replace the practice dataset with a public dataset and document its source.

## Author
Your Name | Data Analyst Portfolio Project
# E-Commerce-Sales-Dashboard
