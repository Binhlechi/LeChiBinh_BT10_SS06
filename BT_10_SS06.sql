-- Tạo bảng OldCustomers
CREATE TABLE OldCustomers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

-- Tạo bảng NewCustomers
CREATE TABLE NewCustomers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);
-- Thêm dữ liệu vào OldCustomers
INSERT INTO OldCustomers (name, city) VALUES
('Nguyễn Văn An', 'Hà Nội'),
('Trần Thị Bình', 'TP.HCM'),
('Lê Văn Cường', 'Hà Nội'),
('Phạm Thị Dung', 'Đà Nẵng'),
('Hoàng Văn Em', 'TP.HCM'),
('Võ Thị Lan', 'Hà Nội'),
('Đỗ Văn Nam', 'Cần Thơ');

-- Thêm dữ liệu vào NewCustomers (một số trùng với OldCustomers)
INSERT INTO NewCustomers (name, city) VALUES
('Nguyễn Văn An', 'Hà Nội'),      -- Trùng với Old
('Trần Thị Bình', 'TP.HCM'),      -- Trùng với Old
('Bùi Thị Oanh', 'Đà Nẵng'),      -- Mới
('Trịnh Văn Phong', 'Hà Nội'),    -- Mới
('Lý Thị Quỳnh', 'Huế'),          -- Mới
('Hoàng Văn Em', 'TP.HCM'),       -- Trùng với Old
('Phan Văn Sơn', 'Hà Nội');       -- Mới
--1. Lấy danh sách tất cả khách hàng (cũ + mới) không trùng lặp (UNION)
SELECT name, city FROM OldCustomers
UNION
SELECT name, city FROM NewCustomers
ORDER BY name;
--2. Tìm khách hàng vừa thuộc bảng OldCustomers vừa thuộc bảng NewCustomers (INTERSECT)
SELECT name, city FROM OldCustomers
INTERSECT
SELECT name, city FROM NewCustomers
ORDER BY name;
--3. Tìm khách hàng chỉ thuộc nhóm mới mà không thuộc nhóm cũ (EXCEPT)
SELECT name, city FROM NewCustomers
EXCEPT
SELECT name, city FROM OldCustomers
ORDER BY name;
--4. Tính số lượng khách hàng ở từng thành phố (dùng GROUP BY city)
-- Tính cho tất cả khách hàng (cũ + mới, không trùng)
SELECT 
    city,
    COUNT(*) AS customer_count
FROM (
    SELECT name, city FROM OldCustomers
    UNION
    SELECT name, city FROM NewCustomers
) AS all_customers
GROUP BY city
ORDER BY customer_count DESC;