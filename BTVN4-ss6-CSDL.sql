/*
	1. Đề xuất giải pháp
    - Hướng tiếp cận 1: Lọc Trễ (Bad Practice)
    Luồng tư duy: Nạp tất cả dữ liệu vào, nhóm lại theo từng khách sạn. Sau đó, trong mỗi nhóm, ta mới bắt đầu lọc ra những đơn 'COMPLETED' bằng HAVING.
	-> Cách này sẽ khiến database phải làm việc thừa
    
    - Hướng tiếp cận 2: Lọc Sớm (Clean Code - Tối ưu)
    Luồng tư duy: Dùng WHERE để vứt bỏ toàn bộ các đơn Hủy/Lỗi. Lúc này, tập dữ liệu chỉ còn lại các đơn thành công. Việc GROUP BY và tính toán AVG bây giờ nhẹ nhàng hơn rất nhiều vì số lượng dòng đã giảm đáng kể.
	-> Đây là cách tối ưu hơn giúp loại bỏ dư thừa ngay từ bước đầu tiên
    
    2. Bảng so sánh:
    | Tiêu chí              | Lọc Trễ (Bad Practice)           | Lọc Sớm (Clean Code - Tối ưu)|
	| ----------------------| -------------------------------- | -----------------------------|
	|  Gánh nặng CPU        |  Rất cao                         | Thấp      				      |
	|  Gánh nặng ram        |  Rất cao                         | Thấp      			 	      |
	|  Hiệu năng            |  Chậm                            | Nhanh                        |
*/

-- Thực thi 
SELECT 
    hotel_id, 
    COUNT(booking_id) AS total_completed_bookings,
    AVG(total_price) AS average_revenue
FROM Bookings
WHERE status = 'COMPLETED'  
GROUP BY hotel_id           
HAVING 
    COUNT(booking_id) >= 50 
    AND AVG(total_price) > 3000000; 
