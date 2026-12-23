# Power BI Dashboard Guide

## 1. Load the data
1. Open Power BI Desktop.
2. Select **Get data → Text/CSV**.
3. Choose `data/ecommerce_sales.csv`.
4. Select **Transform Data**.
5. Confirm `Order_Date` is Date, and numeric columns are Whole Number or Decimal Number as appropriate.
6. Select **Close & Apply**.

## 2. Create these measures
In Power BI, select **Modeling → New measure** and add:

```DAX
Total Revenue = SUM(ecommerce_sales[Revenue])

Total Profit = SUM(ecommerce_sales[Profit])

Total Orders = DISTINCTCOUNT(ecommerce_sales[Order_ID])

Units Sold = SUM(ecommerce_sales[Quantity])

Average Order Value = DIVIDE([Total Revenue], [Total Orders])

Profit Margin % = DIVIDE([Total Profit], [Total Revenue])
```

If Power BI names the imported table differently, replace `ecommerce_sales` with your table name.

## 3. Build the report page
Suggested layout:
- KPI cards: Total Revenue, Total Profit, Total Orders, Units Sold, Profit Margin %.
- Line chart: `Order_Date` (month level) on X-axis, `Total Revenue` on Y-axis.
- Clustered bar chart: `Category` on Y-axis, `Total Revenue` on X-axis.
- Bar chart: `Region` and `Total Profit`.
- Donut chart: `Sales_Channel` and `Total Revenue`.
- Table: `Product`, `Units Sold`, `Total Revenue`, `Total Profit`.

## 4. Add slicers
Add slicers for:
- Order_Date
- Region
- Category
- Sales_Channel

## 5. Format
- Set Revenue and Profit to currency (₹) if presenting the sample values as INR.
- Format Profit Margin % as percentage.
- Use clear chart titles and readable labels.
- Keep consistent spacing and avoid too many colors.
- Test every slicer before saving.

## 6. Save and publish to GitHub
Save the report as `powerbi/ecommerce_sales_dashboard.pbix`.
Export a screenshot and save it as `images/dashboard_screenshot.png`.
Commit both files if the `.pbix` file size is reasonable. Do not upload private company data.
