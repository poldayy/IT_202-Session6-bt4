create database session6_bt4;

use session6_bt4;

-- bảng so sánh 
-- Cách 1 – Lọc trễ
-- khối lượng dữ liệu xử lí lớn, tốn ram, đọc nhiều dòng không cần thiết 

-- Cách 2 – Lọc sớm
-- khối lượng dữ liệu nhỏ, ít tốn ram và tối ưu hơn 

SELECT 
    hotel_id
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50
    AND AVG(total_price) > 3000000;