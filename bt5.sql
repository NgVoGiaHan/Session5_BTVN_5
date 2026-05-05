-- =============================================================================
-- BÀI TẬP 5
-- Họ tên: Nguyễn Võ Gia Hân
-- =============================================================================

-- 1. GIẢI PHÁP KIẾN TRÚC:
-- Để rẽ nhánh logic và tự tạo cột ảo 'Xep_Hang' ngay trong quá trình SELECT, 
-- em sử dụng cấu trúc CASE ... WHEN ... THEN ... ELSE ... END. 
-- Đây là công cụ mạnh mẽ nhất trong SQL để thực hiện các phép so sánh và trả về 
-- giá trị tương ứng cho từng điều kiện mà không cần thay đổi dữ liệu thật trong bảng.


-- 2. XỬ LÝ NGOẠI LỆ (BẮY DỮ LIỆU NULL):
-- Đối với những khách hàng mới đăng ký có total_orders là NULL:
-- * Luồng bắt dữ liệu: Em đặt điều kiện kiểm tra 'total_orders IS NULL' lên đầu tiên 
--   trong cấu trúc CASE hoặc gán họ vào nhóm mặc định (ELSE).
-- * Xử lý: Trong bài này, em sẽ coi NULL tương đương với khách hàng mới (dưới 100 đơn), 
--   nên họ sẽ được xếp hạng 'Bạc' để đảm bảo không bị sót khách hàng khi gửi Email.


-- 3. CODE HOÀN CHỈNH (CÂU TRUY VẤN AN TOÀN NHẤT):

SELECT 
    user_name AS Ten_Khach_Hang,
    CASE 
        -- Xử lý bẫy NULL trước để tránh lỗi logic
        WHEN total_orders IS NULL THEN 'Bạc'
        
        -- Phân loại theo nghiệp vụ
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders BETWEEN 100 AND 500 THEN 'Vàng'
        
        -- Tất cả các trường hợp còn lại (dưới 100 đơn)
        ELSE 'Bạc' 
    END AS Xep_Hang
FROM Users;