-- 1. デリミタの変更 (Thay đổi dấu phân cách)
DELIMITER //
-- 2. プロシージャの作成 (Tạo Procedure với 1 tham số IN)
CREATE PROCEDURE sp_get_products_by_category(
    IN p_category VARCHAR(50) -- Tham số đầu vào: loại sản phẩm
)
BEGIN
    -- truyền vào tham số để lọc (Sử dụng tham số để lọc dữ liệu)
    SELECT product_id, product_name, price, category
    FROM products
    WHERE category = p_category;
END //
-- 3. デリミタを元に戻す (Trả về mặc định)
DELIMITER ;
-- 4. プロシージャの呼び出し (Gọi procedure với giá trị cụ thể)
-- Ví dụ: Lấy danh sách sản phẩm thuộc loại 'Electronics'
CALL sp_get_products_by_category('Electronics');