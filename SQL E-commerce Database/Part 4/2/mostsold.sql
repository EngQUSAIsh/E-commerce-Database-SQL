SELECT
  products.product_id,
  products.name,
  SUM(orderItems.quantity) AS total_qty
FROM orderItems
INNER JOIN products ON products.product_id = orderItems.product_id
GROUP BY products.product_id, products.name
ORDER BY total_qty DESC
LIMIT 1;
