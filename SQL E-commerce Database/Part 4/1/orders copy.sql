SELECT orders.order_id, Users.name AS user_name, SUM(orderItems.quantity * orderItems.price) AS total_amount
FROM orders
INNER JOIN Users      ON Users.user_id = orders.user_id
INNER JOIN orderItems ON orderItems.order_id = orders.order_id
GROUP BY orders.order_id, Users.name
ORDER BY orders.order_id;