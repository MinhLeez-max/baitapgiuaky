-- Tạo database
CREATE DATABASE StudentDB;
GO

USE StudentDB;
GO

-- Tạo bảng students
CREATE TABLE students (
    id            BIGINT IDENTITY(1,1) PRIMARY KEY,
    full_name     NVARCHAR(100) NOT NULL,
    student_code  VARCHAR(20)   UNIQUE,
    email         VARCHAR(100),
    phone         VARCHAR(15),
    address       NVARCHAR(200),
    major         NVARCHAR(50),
    enrollment_year INT
);
GO

-- Dữ liệu mẫu
INSERT INTO students (full_name, student_code, email, phone, address, major, enrollment_year) VALUES
(N'Nguyễn Văn An',     'SV001', 'an.nguyen@email.com',   '0901234561', N'123 Lê Lợi, Hà Nội',        N'CNTT',  2022),
(N'Trần Thị Bình',     'SV002', 'binh.tran@email.com',   '0901234562', N'456 Nguyễn Huệ, TP.HCM',    N'KTPM',  2022),
(N'Lê Hoàng Cường',    'SV003', 'cuong.le@email.com',    '0901234563', N'789 Trần Phú, Đà Nẵng',     N'HTTT',  2023),
(N'Phạm Thị Dung',     'SV004', 'dung.pham@email.com',   '0901234564', N'101 Đinh Tiên Hoàng, HN',   N'KHMT',  2023),
(N'Hoàng Văn Em',      'SV005', 'em.hoang@email.com',    '0901234565', N'202 Hai Bà Trưng, HCM',     N'MMT',   2024),
(N'Vũ Thị Phương',     'SV006', 'phuong.vu@email.com',   '0901234566', N'303 Lý Thường Kiệt, HN',    N'CNTT',  2024),
(N'Đặng Minh Quân',    'SV007', 'quan.dang@email.com',   '0901234567', N'404 Nam Kỳ Khởi Nghĩa, HCM', N'KTPM', 2022),
(N'Bùi Thị Hoa',       'SV008', 'hoa.bui@email.com',     '0901234568', N'505 Bà Triệu, Hà Nội',      N'HTTT',  2023),
(N'Ngô Tuấn Anh',      'SV009', 'tuan.ngo@email.com',    '0901234569', N'606 Lê Duẩn, Đà Nẵng',     N'CNTT',  2024),
(N'Đinh Thị Mai',      'SV010', 'mai.dinh@email.com',    '0901234570', N'707 Trường Chinh, HCM',     N'KHMT',  2022);
GO

SELECT * FROM students;
GO
