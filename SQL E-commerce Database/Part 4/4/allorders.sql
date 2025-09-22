SELECT
  orders.order_id,
  products.name AS product_name,
  orderItems.quantity,
  (orderItems.quantity * orderItems.price) AS total_price
FROM orders
INNER JOIN orderItems ON orderItems.order_id = orders.order_id
INNER JOIN products   ON products.product_id = orderItems.product_id
ORDER BY orders.order_id, products.name;
