create database b2;
use b2;

drop database b2;

CREATE TABLE IF NOT EXISTS Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    stock_quantity INT DEFAULT 0
);

-- Chèn 12 dữ liệu mẫu
INSERT INTO Inventory (item_id, item_name, stock_quantity) VALUES
(1, 'Khẩu trang y tế', 1000),
(2, 'Găng tay cao su', 500),
(3, 'Cồn 70 độ', 200),
(4, 'Bông gòn y tế', 150),
(5, 'Nước muối sinh lý', 300),
(6, 'Kim tiêm 5ml', 800),
(7, 'Băng cá nhân', 450),
(8, 'Dung dịch sát khuẩn', 120),
(9, 'Ống nghiệm', 600),
(10, 'Vật tư Test nhanh', 100), 
(11, 'Nhiệt kế hồng ngoại', 50),
(12, 'Máy đo huyết áp', 30);




-- mẫu gốc 
DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    UPDATE Inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id;
END //

DELIMITER ;

--  phân tích 
--  Viết một câu lệnh CALL tái hiện lại chính xác thao tác gõ nhầm số âm của nhân viên cho mã vật tư item_id = 10.
call AddInventory(10,-5);
SELECT * FROM Inventory WHERE item_id = 10;

-- hiện giờ nếu update sẽ lỗi bởi stock_quantity + p_quantity nếu cộng với số âm thì p_quantity sẽ thành số âm làm giảm trực tiếp số lượng kho .
-- giải pháp : gắn thêm điều kiện ngăn cản

-- sửa 
-- xoá  thủ tục cũ 
drop procedure if exists AddInventory;

-- sửa
delimiter $$ 
create procedure AddInventory (
	in p_item_id int ,
    in p_quantity int
)
begin 
	if p_quantity > 0 then 
    update Inventory
    set stock_quantity = stock_quantity + p_quantity 
    where item_id = p_item_id;
	end if;
end $$ 
delimiter ;






