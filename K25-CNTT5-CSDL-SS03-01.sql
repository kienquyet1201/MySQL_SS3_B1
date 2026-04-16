CREATE TABLE PRODUCTS (
ProductID INT PRIMARY KEY,
ProductName VARCHAR(100),
Category VARCHAR(50),
OriginalPrice DECIMAL (18,2)
);
INSERT INTO PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
VALUES
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
-- lệnh này đang thiếu where nên nếu chạy mà không có where dẫn tới việc dễ làm hỏng tất cả dữ liệu vì nó sẽ giảm giá cho toàn bộ bảng.
-- Bối cảnh & Nghiệp vụ: Siêu thị có hàng nghìn mặt hàng. Phòng Marketing yêu cầu: "Giảm giá 10% cho tất cả sản phẩm thuộc ngành hàng Điện tử (Electronics)".
WHERE Category = 'Electronics';