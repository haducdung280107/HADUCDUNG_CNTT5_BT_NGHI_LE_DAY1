-- 1. Tổng doanh thu từ các đơn hàng hoàn thành
SELECT SUM(total_price) AS tong_doanh_thu
FROM order_details od
JOIN orders o ON od.order_id = o.id
WHERE o.status = 'completed';

-- 2. Thống kê theo danh mục sản phẩm
SELECT 
    category AS ten_danh_muc, 
    COUNT(id) AS so_luong_sp, 
    AVG(price) AS gia_trung_binh
FROM products
GROUP BY category;

-- 3. Khách hàng đã chi trên 500.000đ (Đơn completed)
SELECT 
    c.full_name AS ten_khach, 
    SUM(od.total_price) AS tong_tien_chi
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_details od ON o.id = od.order_id
WHERE o.status = 'completed'
GROUP BY c.id, c.full_name
HAVING SUM(od.total_price) > 500000;

-- 4. Sản phẩm có giá cao hơn giá trung bình toàn siêu thị
SELECT * FROM products
WHERE price > (SELECT AVG(price) FROM products);