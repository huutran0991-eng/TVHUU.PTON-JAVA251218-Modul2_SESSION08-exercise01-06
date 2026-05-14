
DELIMITER //
-- Tạo Procedure với 1 tham số IN (kiểu BIGINT để chứa số tiền lớn)
CREATE PROCEDURE sp_check_order_value(
    IN p_tong_tien BIGINT
)
BEGIN
    -- Sử dụng câu lệnh IF để kiểm tra giá trị tham số truyền vào
--     IF p_tong_tien >= 5000000 THEN
IF p_tong_tien >=5000000 THEN
SELECT 'Đơn hàng giá trị cao' AS Thong_bao;
ELSE 
SELECT 'Đơn hàng bình thường' AS Thong_Bao;
END IF;
END//
-- Trả lại dấu phân cách mặc định
DELIMITER ;

-- Câu lệnh CALL để kiểm tra (Test cases)
-- Test case 1: Tổng tiền lớn hơn 5.000.000 (Sẽ ra "Đơn hàng giá trị cao")
CALL sp_check_order_value(6000000);
-- Test case 2: Tổng tiền nhỏ hơn 5.000.000 (Sẽ ra "Đơn hàng bình thường")
CALL sp_check_order_value(3000000);