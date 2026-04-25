-- 1. Sản phẩm 'Nước giải khát' giá từ 10k - 50k và còn hàng
SELECT * FROM products 
WHERE category = 'Nước giải khát' 
  AND price BETWEEN 10000 AND 50000 
  AND stock > 0;

-- 2. Khách hàng họ "Nguyễn" hoặc ở "Hà Nội"
SELECT * FROM customers 
WHERE full_name LIKE 'Nguyễn %' 
   OR address = 'Hà Nội';

-- 3. Danh sách tổng quan Đơn hàng (Sắp xếp ngày mới nhất lên đầu)
SELECT 
    o.id AS ma_don, 
    o.order_date AS ngay_mua, 
    o.status AS trang_thai, 
    c.full_name AS ten_khach_hang
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

-- 4. Biên lai chi tiết hóa đơn
SELECT 
    c.full_name, 
    o.order_date, 
    p.product_name, 
    od.quantity, 
    p.price AS don_gia
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_details od ON o.id = od.order_id
JOIN products p ON od.product_id = p.id;

-- 5. Danh sách khách hàng chưa từng mua hàng (Marketing)
SELECT * FROM customers 
WHERE id NOT IN (SELECT DISTINCT customer_id FROM orders);