CREATE DATABASE session8;
USE session8;
CREATE TABLE students(
student_id INT AUTO_INCREMENT,
full_name VARCHAR(100) NOT NULL,
class_name VARCHAR(50) NOT NULL,
PRIMARY KEY (student_id)
);
INSERT INTO students(full_name, class_name) 
VALUES 
('Nguyen Van A' , 'IT01'),
('Tran Thi B' , 'IT02'),
('Le Van C' , 'IT03');
-- デリミタの変更 (Thay đổi dấu kết thúc lệnh để SQL không nhầm lẫn)
DELIMITER //
-- プロシージャの作成 (Tạo Procedure)
CREATE PROCEDURE sp_get_all_students()
BEGIN
    -- 全学生のリストを取得 (Truy vấn danh sách toàn bộ sinh viên)
    SELECT student_id, full_name, class_name FROM students;
END //
-- デリミタを元に戻す (Trả lại dấu kết thúc lệnh mặc định)
DELIMITER ;

-- プロシージャの呼び出し (Gọi procedure bằng CALL)
CALL sp_get_all_students();
