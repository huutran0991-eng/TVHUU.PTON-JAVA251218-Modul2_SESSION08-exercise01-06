-- Thay đổi dấu phân cách để tạo Procedure
DELIMITER //

CREATE PROCEDURE sp_get_avg_salary()
BEGIN
    -- 1. Khai báo một biến lưu lương trung bình (Nên có tiền tố v_ để nhận biết là biến)
    DECLARE v_avg_salary DECIMAL(15,2);

    -- 2. Gán giá trị cho biến bằng kết quả truy vấn (Sử dụng hàm AVG và từ khóa INTO)
    SELECT AVG(salary) INTO v_avg_salary 
    FROM employees;

    -- 3. Hiển thị giá trị của biến ra màn hình
    SELECT v_avg_salary AS 'Muc_Luong_Trung_Binh';
END //

-- Trả lại dấu phân cách mặc định
DELIMITER ;

-- Gọi procedure để kiểm tra kết quả
CALL sp_get_avg_salary();