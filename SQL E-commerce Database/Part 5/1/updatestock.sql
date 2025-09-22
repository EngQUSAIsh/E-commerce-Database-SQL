UPDATE products
JOIN (
  SELECT orderItems.product_id, SUM(orderItems.quantity) AS qty_sold
  FROM orderItems
  GROUP BY orderItems.product_id
) totals
ON totals.product_id = products.product_id
SET products.stock = GREATEST(products.stock - totals.qty_sold, 0);