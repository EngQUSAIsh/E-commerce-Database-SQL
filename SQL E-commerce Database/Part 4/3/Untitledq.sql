SELECT
  Users.user_id,
  Users.name,
  COUNT(orders.order_id) AS orders_count
FROM Users
LEFT JOIN orders ON orders.user_id = Users.user_id
GROUP BY Users.user_id, Users.name
ORDER BY Users.user_id;
