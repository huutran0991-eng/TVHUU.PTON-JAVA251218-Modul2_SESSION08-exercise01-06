DELIMITER //

CREATE PROCEDURE sp_classify_student(
    IN p_avg_score DECIMAL(4,2),     -- Điểm trung bình truyền vào
    OUT p_classification VARCHAR(50) -- Kết quả xếp loại trả ra
)
BEGIN
    -- 1. Khai báo biến trung gian
    DECLARE v_rank VARCHAR(50);

    -- 2. Sử dụng CASE để xếp loại dựa trên điểm số
    CASE
        WHEN p_avg_score >= 8.0 THEN 
            SET v_rank = 'Giỏi';
        WHEN p_avg_score >= 6.5 THEN 
            SET v_rank = 'Khá';
        WHEN p_avg_score >= 5.0 THEN 
            SET v_rank = 'Trung bình';
        ELSE 
            SET v_rank = 'Yếu';
    END CASE;

    -- 3. Gán kết quả từ biến trung gian cho tham số OUT
    SET p_classification = v_rank;
END //

DELIMITER ;