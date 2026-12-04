USE MexicanToys;

/**
	Which five stores generated the most revenue, and how did their gross
	profit margins compare?
**/

SELECT
	st.Store_Name,
	MIN(sa.Date) AS earliest_sale_date,
	MAX(sa.Date) AS latest_sale_date,
	SUM(p.Product_Price * sa.Units) AS sales_revenue,
	ROUND(SUM((p.Product_Price - p.Product_Cost) * sa.Units) * 100.0 / SUM(p.Product_Price * sa.Units), 2) AS gross_profit_margin_pct
FROM dbo.sales AS sa
LEFT JOIN dbo.products AS p
	ON p.Product_ID = sa.Product_ID
LEFT JOIN dbo.stores AS st
	ON st.Store_ID = sa.Store_ID
GROUP BY st.Store_Name
ORDER BY sales_revenue DESC;
-- To inspect stores by gross profit margin instead:
-- ORDER BY gross_profit_margin_pct DESC;


-- Validating the date range covered by the sales data.
SELECT
	MIN(sa.Date) AS earliest_sale_date,
	MAX(sa.Date) AS latest_sale_date
FROM dbo.sales AS sa
LEFT JOIN dbo.products AS p
	ON p.Product_ID = sa.Product_ID
LEFT JOIN dbo.stores AS st
	ON st.Store_ID = sa.Store_ID

	

/**
	The five stores that generated the most revenue:
	1. Maven Toys Ciudad de Mexico 2 (30.63% gross profit margin)
	2. Maven Toys Guadalajara 3		 (27.05% gross profit margin)
	3. Maven Toys Ciudad de Mexico 1 (25.67% gross profit margin)
	4. Maven Toys Toluca 1		     (25.44% gross profit margin)
	5. Maven Toys Monterrey 2	     (28.63% gross profit margin)
**/
