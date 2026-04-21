-- đang đặt SUM(total_price) > 0 vào mệnh đề WHERE.
-- Mệnh đề WHERE chạy trước khi dữ liệu được gom nhóm (GROUP BY).
-- Tại thời điểm WHERE đang chạy, Database chỉ nhìn thấy từng bản ghi đơn lẻ, nó chưa hề biết "tổng" của nhóm đó là bao nhiêu. 
-- Do đó, việc yêu cầu nó lọc theo một hàm tổng hợp (SUM) ở bước này là bất khả thi về mặt logic kiến trúc.
USE SS6;
SELECT 
    city, 
    SUM(total_price) AS revenue
FROM 
    Bookings
WHERE 
    status = 'COMPLETED'
GROUP BY 
    city
HAVING 
    SUM(total_price) > 0;