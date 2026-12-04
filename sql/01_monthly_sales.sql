USE MexicanToys;

-- How did monthly revenue and units sold change over time?

SELECT
	DATETRUNC(month, sa.Date) AS month,
	ROUND(SUM(p.Product_Price * sa.Units), 2) AS sales_revenue,
	SUM(p.Product_Price * sa.Units) - LAG(SUM(p.Product_Price * sa.Units)) OVER (ORDER BY DATETRUNC(month, sa.Date)) AS sales_change,
	SUM(sa.Units) AS units_sold,
	SUM(sa.Units) - LAG(SUM(sa.Units)) OVER (ORDER BY DATETRUNC(month, sa.Date)) AS units_change
FROM dbo.sales AS sa
LEFT JOIN dbo.products AS p
	ON p.Product_ID = sa.Product_ID
GROUP BY DATETRUNC(month, sa.Date)
ORDER BY month ASC;

SELECT
	DATETRUNC(year, sa.Date) AS year,
	ROUND(SUM(p.Product_Price * sa.Units), 2) AS sales_revenue,
	SUM(p.Product_Price * sa.Units) - LAG(SUM(p.Product_Price * sa.Units)) OVER (ORDER BY DATETRUNC(year, sa.Date)) AS sales_change,
	SUM(sa.Units) AS units_sold,
	SUM(sa.Units) - LAG(SUM(sa.Units)) OVER (ORDER BY DATETRUNC(year, sa.Date)) AS units_change
FROM dbo.sales AS sa
LEFT JOIN dbo.products AS p
	ON p.Product_ID = sa.Product_ID
GROUP BY DATETRUNC(year, sa.Date)
ORDER BY year ASC;

-- Monthly declines were more frequent in the available 2023 comparisons.
-- Coverage: January 2022–September 2023; annual totals cover unequal periods.
