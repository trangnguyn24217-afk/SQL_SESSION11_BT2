-- Xóa thủ tục cũ
DROP PROCEDURE IF EXISTS AddInventory;

DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    -- Chỉ thực hiện nếu số lượng hợp lệ (> 0)
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    ELSE
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Lỗi: Số lượng nhập kho phải lớn hơn 0.';
    END IF;
END //

DELIMITER ;