# Mexico Toy Sales Analysis

SQL Server and Power BI analysis of revenue, units sold, product-category profitability, and store performance for the fictional Maven Toys retail chain.

**Analysis period:** January 1, 2022–September 30, 2023.

## Dashboard

![Mexico Toy Sales dashboard showing revenue, units sold, gross profit, category performance, and top stores](images/dashboard.webp)

[Download the Power BI report](powerbi/mexico_toy_sales.pbix)

## Business Questions

1. How did monthly revenue and units sold change over time?
2. Which product categories generated the most revenue and gross profit?
3. Which five stores generated the most revenue, and how did their gross profit margins compare?

## Results at a Glance

| Metric | Result |
|---|---:|
| Total sales revenue | $14,444,572.35 |
| Total units sold | 1,090,565 |
| Total gross profit | $4,014,029.00 |
| Overall gross profit margin | 27.79% |

These totals cover the entire available period. Gross profit excludes operating expenses and is not net profit.

## Dataset and Tools

**Source:** [Mexico Toy Sales — Maven Analytics](https://mavenanalytics.io/data-playground/mexico-toy-sales).

Maven Analytics provides sales and inventory data for a fictional toy-store chain in Mexico. This analysis uses the sales, products, and stores tables. Inventory is outside the scope of the completed analysis.

**Tools:** SQL Server, SQL Server Management Studio, Power BI Desktop, and DAX.

The SQL scripts use `DATETRUNC`, which requires SQL Server 2022 or later when running on SQL Server.

## Repository Contents

| Path | Contents |
|---|---|
| `sql/01_monthly_sales.sql` | Monthly and annual revenue, units sold, and changes from the preceding period |
| `sql/02_product_category_sales.sql` | Revenue and gross profit by product category |
| `sql/03_store_revenue_and_margins.sql` | Store revenue rankings, gross profit margins, and date-range validation |
| `powerbi/mexico_toy_sales.pbix` | Completed Power BI report |
| `images/dashboard.webp` | Dashboard preview |
| `README.md` | Project overview, methodology, findings, recommendations, and limitations |

## Methodology and Metric Definitions

Sales records were joined to products using `Product_ID` and to stores using `Store_ID`. SQL aggregates produced monthly, category, and store summaries for Power BI.

| Metric | Calculation |
|---|---|
| Sales revenue | Sum of product price × units sold |
| Units sold | Sum of units |
| Gross profit | Sum of (product price − product cost) × units sold |
| Gross profit margin | Gross profit ÷ sales revenue |
| Monthly change | Current month total − preceding month total |
| Decline frequency | Number of negative monthly changes ÷ number of valid monthly comparisons |

Revenue and gross profit use the prices and costs provided in the products table. The overall gross profit margin is calculated from total gross profit divided by total revenue; it is not an arithmetic average of store margins.

Date checks established coverage from January 1, 2022 through September 30, 2023. January 2022 has no preceding month in the dataset and is excluded from the monthly-change denominator. January 2023 is compared with December 2022.

### Power BI Measures

```dax
Total Sales Revenue =
SUM(MonthlySales[sales_revenue])

Total Units Sold =
SUM(MonthlySales[units_sold])

Total Gross Profit =
SUM(ProductCategorySales[total_gross_profit])

Gross Profit Margin (%) =
DIVIDE(
    SUM(ProductCategorySales[total_gross_profit]),
    SUM(ProductCategorySales[total_sales_revenue])
)
```

The gross profit margin measure is formatted as a percentage in Power BI.

## Observations

### Monthly Revenue and Units Sold

| Measure | 2022: 11 valid comparisons | 2023: 9 valid comparisons |
|---|---:|---:|
| Revenue declines | 5 of 11 (45.5%) | 7 of 9 (77.8%) |
| Units-sold declines | 4 of 11 (36.4%) | 6 of 9 (66.7%) |

Monthly declines occurred more frequently in the available 2023 comparisons. These percentages describe decline frequency, not decline magnitude or full-year performance. The dataset contains twelve months in 2022 and nine months in 2023.

### Product Categories

Toys, Arts & Crafts, and Electronics generated the most revenue, in that order. By gross profit, the order was Toys, Electronics, and Arts & Crafts.

| Category | Sales revenue | Gross profit |
|---|---:|---:|
| Toys | $5,093,241.00 | $1,079,527.00 |
| Art & Crafts | $2,705,364.26 | $753,354.00 |
| Electronics | $2,246,771.25 | $1,001,437.00 |
| Games | $2,226,836.27 | $673,993.00 |
| Sports & Outdoors | $2,172,359.57 | $505,718.00 |

Electronics generated **$458,593.01 less revenue** than Arts & Crafts but **$248,083.00 more gross profit**. Its gross profit margin was **44.57%**, compared with **27.85%** for Arts & Crafts: a difference of **16.73 percentage points**.

### Store Performance

| Revenue rank | Store | Sales revenue | Gross profit margin |
|---|---|---:|---:|
| 1 | Maven Toys Ciudad de Mexico 2 | $554,553.43 | 30.63% |
| 2 | Maven Toys Guadalajara 3 | $449,354.91 | 27.05% |
| 3 | Maven Toys Ciudad de Mexico 1 | $433,556.21 | 25.67% |
| 4 | Maven Toys Toluca 1 | $411,157.32 | 25.44% |
| 5 | Maven Toys Monterrey 2 | $372,998.82 | 28.63% |

Monterrey 2 had the second-highest gross profit margin within the top-five revenue group.

Across all stores, **Maven Toys Morelia 1 had the highest gross profit margin at 33.14%**, despite ranking **25th in revenue**, with **$273,060.05** in sales. Revenue ranking and margin ranking were checked separately.

## Insights

- **Monthly decline frequency increased in the available 2023 period.** Different calendar coverage and possible seasonal effects limit conclusions about deterioration between years. The analysis does not establish the causes of these changes.
- **Revenue leadership and gross profitability differ.** Electronics retained approximately 44.6 cents of gross profit per revenue dollar, giving it the highest category gross profit margin. This supports investigating growth opportunities, but does not establish that additional promotion or a broader assortment will increase profit.
- **Store revenue and margin rankings reveal different strengths.** Ciudad de Mexico 2 led revenue, while Morelia 1 led gross margin. Product mix and pricing are possible explanations to investigate, rather than established causes. Operating expenses are needed to assess whether gross-profit advantages persist after operating costs.

## Recommendations

These are proposed next steps, not interventions tested in this project.

1. **Assess store operating profitability.** Obtain store-level operating expenses and apply a consistent method for allocating shared costs. Additional financial information would be needed to assess net profit and cash generation.
2. **Pilot an Electronics promotion.** Test in selected stores against comparable stores without the promotion. Evaluate incremental gross profit after promotional costs, revenue, units sold, and any reduction in sales of other categories. Expand only if the improvement justifies the cost.
3. **Test assortment expansion separately.** After checking demand and stock availability, pilot a broader Electronics product range. Track gross profit, inventory sell-through, and markdowns to assess whether the added assortment justifies its inventory investment.

## Limitations

- The dataset describes a fictional business.
- Coverage is January 2022–September 2023. Comparing annual totals directly would compare twelve months against nine.
- Monthly decline frequencies are descriptive and are not adjusted for seasonality.
- Revenue and gross profit are calculated using the supplied product prices and costs; transaction-specific price changes, discounts, or cost changes are not modeled.
- The analysis does not establish causal drivers of sales changes or margin differences.
- Operating expenses, additional expenses required for net profit, and cash-flow information are not included in the analysis.
- Customer acquisition costs and customer lifetime value are unknown.
- Historical gross margins do not predict the results of future promotions or assortment changes.

## How to Explore or Reproduce the Analysis

1. View the dashboard image above or download the Power BI report and open it in Power BI Desktop.
2. Download the source dataset from Maven Analytics.
3. Import the sales, products, and stores files into SQL Server as `dbo.sales`, `dbo.products`, and `dbo.stores`.
4. Use a database named `MexicanToys`, or update the `USE` statements in the SQL scripts to match your database.
5. Run the SQL scripts to inspect the monthly, category, and store results.
6. To refresh the Power BI report, update its SQL Server connection to your own server and database. Use the monthly, category, and store summary results for the corresponding report tables.

The raw source files are available from Maven Analytics; they are not included in this repository.

## Authorship and Assistance

I wrote the SQL analysis and built the Power BI report, submitting my initial work before receiving review feedback. I also drafted the initial observations, insights, and recommendations.

ChatGPT assisted with technical troubleshooting, post-submission review and refinements, OIR development, and README drafting. I reviewed the findings and implemented the report revisions.

