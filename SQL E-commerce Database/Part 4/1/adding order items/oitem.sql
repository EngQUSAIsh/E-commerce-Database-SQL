
INSERT INTO orderItems (order_id, product_id, quantity, price) VALUES

(1, 5, 1, (SELECT price FROM products WHERE product_id = 5)),   
(1, 4, 1, (SELECT price FROM products WHERE product_id = 4)),   


(2, 2, 1, (SELECT price FROM products WHERE product_id = 2)),   
(2, 5, 2, (SELECT price FROM products WHERE product_id = 5)),    


(3, 7, 1, (SELECT price FROM products WHERE product_id = 7)),    
(3, 9, 1, (SELECT price FROM products WHERE product_id = 9));   
