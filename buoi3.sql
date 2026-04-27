-- 1
SELECT SUM(total_price) AS Total_Revenue
FROM order_details od
INNER JOIN orders o 
ON od.order_id = o.id
WHERE o.status = 'completed';

-- 2
SELECT 
    category AS 'Tên Danh Mục', 
    COUNT(id) AS 'Số lượng SP', 
    AVG(price) AS 'Giá trung bình'
FROM products
GROUP BY category;

-- 3 
SELECT 
    c.full_name AS 'Tên khách', 
    SUM(od.total_price) AS 'Tổng tiền đã chi'
FROM customers c
INNER JOIN orders o 
ON c.id = o.customer_id
INNER JOIN order_details od 
ON o.id = od.order_id
WHERE o.status = 'completed'
GROUP BY c.id, c.full_name
HAVING SUM(od.total_price) > 500000;

-- 4 
SELECT 
	product_name, 
    price
FROM products
WHERE price > (
	SELECT AVG(price) 
    FROM products
);