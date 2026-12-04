USE MexicanToys;

-- Which product categories generated the most revenue and gross profit?

SELECT
	p.Product_Category,
	SUM(p.Product_Price * sa.Units) AS total_sales_revenue,
	SUM((p.Product_Price - p.Product_Cost) * sa.Units) AS total_gross_profit,
	ROUND(SUM((p.Product_Price - p.Product_Cost) * sa.Units) * 100.0 / SUM(p.Product_Price * sa.Units), 2) AS gross_profit_margin_pct
FROM dbo.sales AS sa
LEFT JOIN dbo.products AS p
	ON p.Product_ID = sa.Product_ID
GROUP BY p.Product_Category
ORDER BY total_sales_revenue DESC, total_gross_profit DESC;

-- Toys generated the most revenue and gross profit
