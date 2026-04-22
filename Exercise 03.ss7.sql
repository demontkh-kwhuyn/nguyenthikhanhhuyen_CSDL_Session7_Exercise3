/*
Cơ chế 'Short-circuit' của EXISTS
Tìm thấy là nghỉ: Với mỗi học viên, chỉ cần tìm thấy duy nhất 1 giao dịch trong năm 2024,
EXISTS sẽ dừng tìm kiếm ngay lập tức cho học viên đó. Nó không cần quét hết bảng Payments.
Tiết kiệm RAM: NOT IN phải nạp toàn bộ danh sách ID từ Subquery vào bộ nhớ để so sánh.
Với 5 triệu học viên, điều này gây tốn tài nguyên kinh khủng, 
trong khi EXISTS chỉ kiểm tra sự tồn tại (True/False).
*/
create database BaiTaps7;
use BaiTaps7;
CREATE TABLE Students_1 (
    id INT PRIMARY KEY,
    email VARCHAR(100)
);

CREATE TABLE Payments_1 (
    payment_id INT PRIMARY KEY,
    student_id INT,
    payment_date DATE
);

INSERT INTO Students_1 (id, email) VALUES 
(1, 'active_user@gmail.com'),
(2, 'old_buyer@gmail.com'),
(3, 'sleeping_user@gmail.com'),
(4, 'new_vip@gmail.com');

INSERT INTO Payments_1 (payment_id, student_id, payment_date) 
VALUES 
(101, 1, '2024-05-20'),
(102, 2, '2023-12-15'),
(103, 4, '2024-01-10');

SELECT s.email 
FROM Students_1 s 
WHERE NOT EXISTS (
    SELECT 1 
    FROM Payments_1 p 
    WHERE p.student_id = s.id 
      AND p.payment_date BETWEEN '2024-01-01' AND '2024-12-31'
);

/*
Với 5 triệu user, NOT EXISTS kết hợp với Index trên 
cột student_id sẽ giúp hệ thống quét cực nhanh thay vì bị "treo" như khi dùng NOT IN.*/