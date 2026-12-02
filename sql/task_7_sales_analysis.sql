-- Query 1: Overall business performance
SELECT
    SUM(s.quantity_sold) AS total_units_sold,
    SUM(s.quantity_sold * s.unit_selling_price) AS total_revenue,
    SUM(s.quantity_sold * p.purchase_price) AS total_cost,
    SUM(s.quantity_sold * (s.unit_selling_price - p.purchase_price)) AS gross_profit
FROM sales s
JOIN products p
    ON s.product_id = p.product_id;
	
-- Query 2: Revenue by product
SELECT
    p.product_name,
    SUM(s.quantity_sold * s.unit_selling_price) AS total_revenue
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC;

-- Query 3: Units sold by product
SELECT
    p.product_name,
    SUM(s.quantity_sold) AS units_sold
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY units_sold DESC;

-- Query 4: Daily sales analysis
SELECT
    sale_date,
    SUM(quantity_sold * unit_selling_price) AS daily_revenue
FROM sales
GROUP BY sale_date
ORDER BY sale_date;

-- Query 5: Highest revenue day
SELECT
    sale_date,
    SUM(quantity_sold * unit_selling_price) AS daily_revenue
FROM sales
GROUP BY sale_date
ORDER BY daily_revenue DESC
LIMIT 1;


-- query 6:
SELECT
    product_id,
    product_name,
    stock_qty,
    reorder_level,
    CASE
        WHEN stock_qty <= reorder_level THEN 'REORDER'
        ELSE 'OK'
    END AS stock_status
FROM products
ORDER BY stock_qty ASC;

SELECT
    product_name,
    stock_qty,
    reorder_level
FROM products
WHERE stock_qty <= reorder_level;