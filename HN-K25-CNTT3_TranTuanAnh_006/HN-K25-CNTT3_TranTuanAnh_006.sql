CREATE TABLE MySQL_Workbench;

USE MySQL_Workbench;

 
-- PHẦN 1: TẠO CƠ SỞ DỮ LIỆU VÀ CÁC BẢNG

-- 1. Tạo bảng 
CREATE TABLE Users (
    user_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Categories (
    category_id VARCHAR(5) PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Books (
    book_id VARCHAR(5) PRIMARY KEY,
    title VARCHAR(100) NOT NULL UNIQUE,
    category_id VARCHAR(5) NOT NULL,
    price DECIMAL(10, 2) NOT NULL, -- Giá đền bù
    stock INT NOT NULL,            -- Số lượng tồn kho
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Borrows (
    borrow_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id VARCHAR(5) NOT NULL,
    book_id VARCHAR(5) NOT NULL,
    borrow_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL, -- 'Borrowing', 'Returned', 'Lost'
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

-- 2. Chèn dữ liệu vào các bảng

-- Chèn dữ liệu bảng Users
INSERT INTO Users (user_id, full_name, email, phone) VALUES
('U01', 'Nguyễn Văn An', 'a@m.com', '0912345678'),
('U02', 'Trần Thị Bích', 'b@m.com', '0923456789'),
('U03', 'Lê Hoàng Minh', 'mi@m.com', '0934567890'),
('U04', 'Phạm Thu Hà', 'h@m.com', '0945678901'),
('U05', 'Võ Quốc Huy', 'hu@gmail.com', '0956789012');

-- Chèn dữ liệu bảng Categories
INSERT INTO Categories (category_id, category_name) VALUES
('C01', 'IT'),
('C02', 'Literature'),
('C03', 'Science'),
('C04', 'History');

-- Chèn dữ liệu bảng Books
INSERT INTO Books (book_id, title, category_id, price, stock) VALUES
('B01', 'Clean Code', 'C01', 250000.00, 10),
('B02', 'Design Pattern', 'C01', 300000.00, 5),
('B03', 'Tat Den', 'C02', 50000.00, 20),
('B04', 'Universe', 'C03', 150000.00, 8),
('B05', 'Sapiens', 'C04', 200000.00, 15);

-- Chèn dữ liệu bảng Borrows
INSERT INTO Borrows (user_id, book_id, borrow_date, status) VALUES
('U01', 'B01', '2025-10-01', 'Borrowing'),
('U02', 'B03', '2025-10-02', 'Returned'),
('U01', 'B02', '2025-10-03', 'Returned'),
('U04', 'B05', '2025-10-04', 'Lost'),
('U05', 'B01', '2025-10-05', 'Borrowing');

-- 3. Cập nhật sách 'Sapiens': tăng stock thêm 10 và tăng price lên 5%
UPDATE Books 
SET stock = stock + 10, 
    price = price * 1.05 
WHERE title = 'Sapiens';

-- 4. Cập nhật số điện thoại user U03
UPDATE Users 
SET phone = '0999999999' 
WHERE user_id = 'U03';

-- 5. Xóa các bản ghi 'Returned' trước ngày 2025-10-03
DELETE FROM Borrows 
WHERE status = 'Returned' AND borrow_date < '2025-10-03';


-- PHẦN 2: TRUY VẤN DỮ LIỆU CƠ BẢN

-- 6. Liệt kê sách có giá từ 100,000 đến 250,000 và đang có (stock > 0)
SELECT book_id, title, price 
FROM Books 
WHERE price BETWEEN 100000 AND 250000 AND stock > 0;

-- 7. Lấy thông tin email người dùng có họ 'Nguyen'
SELECT full_name, email 
FROM Users 
WHERE full_name LIKE 'Nguyễn%';

-- 8. Hiển thị danh sách mượn, sắp xếp ngày mượn giảm dần
SELECT borrow_id, user_id, borrow_date 
FROM Borrows 
ORDER BY borrow_date DESC;

-- 9. Lấy 3 sách có giá đền bù đắt nhất
SELECT * FROM Books 
ORDER BY price DESC 
LIMIT 3;

-- 10. Phân trang: Bỏ qua 2 sách đầu, lấy 2 sách tiếp theo
SELECT title, stock 
FROM Books 
LIMIT 2 OFFSET 2;


-- PHẦN 3: TRUY VẤN DỮ LIỆU NÂNG CAO

-- 11. Chỉ lấy những phiếu đang có trạng thái 'Borrowing'
SELECT b.borrow_id, u.full_name, bk.title, b.borrow_date
FROM Borrows b
JOIN Users u ON b.user_id = u.user_id
JOIN Books bk ON b.book_id = bk.book_id
WHERE b.status = 'Borrowing';

-- 12. Liệt kê tất cả danh mục và tựa sách thuộc danh mục đó 
SELECT c.category_name, b.title
FROM Categories c
LEFT JOIN Books b ON c.category_id = b.category_id;


