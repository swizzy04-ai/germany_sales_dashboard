SELECT COUNT(*) AS total_rows,
       ROUND(SUM(revenue_eur), 2) AS total_revenue,
       ROUND(SUM(profit_eur), 2) AS total_profit
FROM `clean-node-518607-p5.sales_de.Orders`;
SELECT city,
       ROUND(SUM(revenue_eur), 2) AS revenue,
       ROUND(SUM(profit_eur), 2) AS profit
FROM `clean-node-518607-p5.sales_de.Orders`
GROUP BY city
ORDER BY revenue DESC;
SELECT FORMAT_DATE('%Y-%m', order_date) AS month,
       ROUND(SUM(revenue_eur), 2) AS revenue
FROM `clean-node-518607-p5.sales_de.Orders`
GROUP BY month
ORDER BY month;
SELECT category,
       ROUND(SUM(revenue_eur), 2) AS revenue,
       ROUND(SUM(profit_eur) / SUM(revenue_eur) * 100, 1) AS margin_pct,
       ROUND(AVG(returned) * 100, 1) AS return_rate_pct
FROM `clean-node-518607-p5.sales_de.Orders`
GROUP BY category
ORDER BY revenue DESC;