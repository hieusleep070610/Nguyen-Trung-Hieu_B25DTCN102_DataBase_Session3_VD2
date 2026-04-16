-- 1. Cấu trúc bảng ban đầu
CREATE TABLE SHIPPERS (
    ShipperID INT PRIMARY KEY IDENTITY(1,1),
    ShipperName VARCHAR(255),
    Phone VARCHAR(20)
);

-- 2. DÒNG LỆNH LỖI 1: Hệ thống báo "Syntax Error"
-- Hãy tìm xem dấu nháy đơn đang bị thiếu ở đâu?
-- Dấu nháy đơn thiếu ở sau phần giao hàng nhanh
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Giao Hàng Nhanh', '0901234567');


-- 3. DÒNG LỆNH LỖI 2: Hệ thống chạy được nhưng dữ liệu bị "Kẹt" (Thiếu thông tin)
-- Tại sao cột Phone lại bị NULL trong trường hợp này?
-- Việc để không mặc định điền thông tin tất cả cột mà ở đây chỉ điền ShippersName , nên Phone bị null
INSERT INTO SHIPPERS
VALUES ('Viettel Post');

-- Sửa
INSERT INTO SHIPPERS (ShipperName, Phone) 
values ('Viettel Post', '0987654321');