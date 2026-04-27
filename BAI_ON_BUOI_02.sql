CREATE DATABASE `Bai02`;
-- Bài này do DEMON tự làm
USE `Bai02`;
-- trước hết bài này ta sẽ có những thứ như sau
-- Bảng Danh mục
-- Bảng Sản phẩm
-- Bảng khách hàng
-- Bảng Đặt đồ
-- Bảng chi tiết đơn hàng 

-- TẠO BẢNG DANH MỤC
CREATE TABLE `Category`(
	`Category_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Category_Name` VARCHAR(100) NOT NULL
);


-- TẠO BẢNG SẢN PHẨM
CREATE TABLE `Product`(
	`Product_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Product_Name` VARCHAR(150) NOT NULL,
    `Category_Id` INT NOT NULL,
    `Price` BIGINT NOT NULL,
    `Stock` INT CHECK(`Stock` > 0),
    CONSTRAINT `fk_Category_Product`
    FOREIGN KEY (`Category_Id`) REFERENCES `Category`(`Category_Id`)
);


-- TẠO BẢNG KHÁCH HÀNG
CREATE TABLE `Customer`(
	`Customer_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Customer_Name` VARCHAR(150) NOT NULL ,
    `Address` VARCHAR(255) NOT NULL
);

-- TẠO BẢNG ĐẶT ĐỒ
CREATE TABLE `Order`(
	`Order_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Customer_Id` INT NOT NULL,
    `Order_Day` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `Status` VARCHAR(150),
    CONSTRAINT `fk_Customer_Order`
    FOREIGN KEY (`Customer_Id`) REFERENCES `Customer`(`Customer_Id`)
);

-- TẠO BẢNG CHI TIẾT
CREATE TABLE `Order_Detail`(
	`OrderDetail_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Order_Id` INT NOT NULL,
    `Product_Id` INT NOT NULL,
    `Quantity` INT NOT NULL CHECK(`Quantity` > 0),
    `Unit_Price` BIGINT NOT NULL CHECK (`Unit_Price` > 0),
    CONSTRAINT `fk_Order_OD`
    FOREIGN KEY (`Order_Id`) REFERENCES `Order` (`Order_Id`),
    CONSTRAINT `fk_Product_OD`
    FOREIGN KEY (`Product_Id`) REFERENCES `Product` (`Product_Id`)
);

-- THÊM DỮ LIỆU DATA MẪU
INSERT INTO `Category`
VALUES 
(1,'Nước giải khát'),
(2,'Đồ ăn'),
(3,'Đồ gia dụng');

INSERT INTO `Product`
VALUES
(1,'Coca Cola', 1, 10000, 50),
(2,'Pepsi', 1, 12000, 30),
(3,'Trà sữa', 1, 45000, 10),
(4,'Nước cam', 1, 60000, 20),
(5,'Bánh mì', 2, 15000, 40),
(6,'Mì tôm', 2, 5000, 100);


INSERT INTO `customer`
VALUES
(1,'Nguyễn Văn A', 'Hà Nội'),
(2,'Trần Văn B', 'Hải Dương'),
(3,'Nguyễn Thị C', 'Hồ Chí Minh'),
(4,'Lê Văn D', 'Hà Nội'),
(5,'Phạm Thị E', 'Đà Nẵng'),
(6,'Nguyễn Văn F', 'Hải Phòng'),
(7,'Hoàng Văn G', 'Hà Nội'),
(8,'Đỗ Thị H', 'Nam Định'),
(9,'Nguyễn Văn I', 'Huế'),
(10,'Bùi Văn K', 'Hà Nội');


INSERT INTO `order`
VALUES
(1,1, '2026-04-20', 'Đã giao'),
(2,2, '2026-04-22', 'Đang xử lý'),
(3,3, '2026-04-25', 'Đã giao'),
(4,5, '2026-04-26', 'Đã hủy');


INSERT INTO `order_detail`
VALUES
(1, 1, 1, 2, 10000),
(2, 1, 2, 1, 12000),
(3, 2, 3, 1, 45000),
(4, 3, 1, 3, 10000);

-- Lấy danh sách các sản phẩm thuộc danh mục 'Nước giải khát' có giá bán từ 10.000đ đến 50.000đ và vẫn còn hàng trong kho.

-- KẾT QUẢ SẼ LÀ: SẼ CÓ CẢ 4: COCA, PÉP SY, TRÀ SỮA  ( NƯỚC CAM VÌ CÓ GIÁ VƯỢT QUA 50K)
SELECT `Product_Id`, `Product_Name` FROM `product`
WHERE (`Category_Id` = 1 AND `Price` BETWEEN 10000 AND 50000) AND `Stock` > 0;

-- Tìm những khách hàng có họ là "Nguyễn" HOẶC địa chỉ ở "Hà Nội".
 -- KẾT Quả
-- 1	Nguyễn Văn A	Hà Nội
-- 3	Nguyễn Thị C	Hồ Chí Minh
-- 4	Lê Văn D	Hà Nội
-- 6	Nguyễn Văn F	Hải Phòng
-- 7	Hoàng Văn G	Hà Nội
-- 9	Nguyễn Văn I	Huế
-- 10	Bùi Văn K	Hà Nội
SELECT `Customer_Id`, `Customer_Name` FROM `customer`
WHERE `Customer_Name` LIKE 'Nguyễn %' OR `Address` = 'Hà Nội';

-- In ra danh sách tổng quan Đơn hàng gồm: Mã Đơn, Ngày Mua, Trạng thái và Tên Khách Hàng. Sắp xếp kết quả theo ngày mua mới nhất lên đầu.
SELECT O.`Order_Id`, O.`Order_Day`, C.`Customer_Name`, O.`Status`
FROM `order` O
INNER JOIN `customer` C ON C.`Customer_Id` = O .`Customer_Id`
ORDER BY O. `Order_Day` DESC;

-- Một khách hàng gọi lên tổng đài hỏi về chi tiết hóa đơn. Hãy in ra biên lai gồm: Tên khách hàng, Ngày mua, Tên sản phẩm, Số lượng mua, Đơn giá.
-- LẤY MỘT KHÁCH HÀNG THÌ TA SẼ DÙNG WHERE ĐỂ LẤY NGƯỜI ĐÓ
SELECT C. `Customer_Name`, O.`Order_Day`, P.`Product_Name`, OD.`Quantity`, OD.`Unit_Price`
FROM `order_detail` OD
INNER JOIN `order` O ON O.`Order_Id` = OD.`Order_Id`
INNER JOIN `customer` C ON  C.`Customer_Id` = O.`Customer_Id`
INNER JOIN `product` P ON P.`Product_Id` = OD. `Product_Id`
WHERE C.`Customer_Id` = 1;
 
 -- Phòng Marketing cần danh sách những khách hàng chưa từng mua bất kỳ đơn hàng nào để gửi mã giảm giá kích cầu. Lấy ra thông tin của họ. 
 -- ĐỂ CHẮC KHÔNG NHẬN GIÁ TRỊ NULL RỒI BỊ LỖI TA ĐẶT THÊM ĐIỀU KIỆN WHERE ĐỂ LỌC
 SELECT `Customer_Name`
 FROM `customer`
 WHERE `Customer_Id` NOT IN (SELECT `Customer_Id` FROM `order`
							 WHERE `Customer_Id` IS NOT NULL);
-- KẾT QUÁ CÓ: 
-- 4	Lê Văn D	Hà Nội
-- 6	Nguyễn Văn F	Hải Phòng
-- 7	Hoàng Văn G	Hà Nội
-- 8	Đỗ Thị H	Nam Định
-- 9	Nguyễn Văn I	Huế
-- 10	Bùi Văn K	Hà Nội
