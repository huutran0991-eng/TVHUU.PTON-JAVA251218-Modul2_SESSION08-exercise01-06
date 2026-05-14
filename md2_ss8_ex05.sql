DELIMITER //

CREATE PROCEDURE sp_check_employee_income(
    IN p_emp_name VARCHAR(255), -- 従業員名 (Tên nhân viên)
    IN p_salary DECIMAL(15,2)   -- 給与 (Mức lương)
)
BEGIN
    -- 変数の宣言: 収入レベルを保存する (Khai báo biến lưu mức thu nhập)
    DECLARE v_income_level VARCHAR(50);

    -- 条件分岐による判定 (Xác định bằng câu lệnh điều kiện)
    IF p_salary >= 15000000 THEN
        SET v_income_level = 'Thu nhập cao';　	
    ELSEIF p_salary >= 8000000 THEN
        SET v_income_level = 'Thu nhập trung bình';
    ELSE
        SET v_income_level = 'Thu nhập thấp';
    END IF;

    -- 結果の表示 (Hiển thị kết quả)
    SELECT p_emp_name AS employee_name, v_income_level AS income_status;
END //

DELIMITER ;