CREATE DATABASE quanlisinhvien;
USE quanlisinhvien;

CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL UNIQUE,
    date_of_birth DATE NOT NULL,
    sex BIT DEFAULT 1,         -- 0 = nữ, 1 = nam
    phone VARCHAR(11) NOT NULL UNIQUE,
    address VARCHAR(150) NOT NULL,
    point INT NOT NULL CHECK (point >= 0) DEFAULT 100
);

INSERT INTO Student (full_name, date_of_birth, sex, phone, address, point) VALUES
('Nguyen Van N', '2003-01-10', 1, '0912345001', 'Ha Noi', 85),
('Tran Thi J', '2004-03-15', 0, '0912345002', 'Hai Phong', 92),
('Le Van H', '2002-12-20', 1, '0912345003', 'Da Nang', 40),
('Pham Thi D', '2003-07-18', 0, '0912345004', 'Thai Nguyen', 75),
('Hoang Van E', '2001-11-05', 1, '0912345005', 'Ha Nam', 25),
('Vu Thi F', '2002-09-22', 0, '0912345006', 'Nam Dinh', 88),
('Ngo Van G', '2003-02-14', 1, '0912345007', 'Thanh Hoa', 60),
('Bui Thi H', '2004-06-30', 0, '0912345008', 'Ninh Binh', 95),
('Dinh Van I', '2001-04-12', 1, '0912345009', 'Nghe An', 55),
('Pham Thi K', '2003-10-29', 0, '0912345010', 'Hue', 78);

UPDATE Student
SET point = 60
WHERE sex =1;

DELETE FROM Student
WHERE point < 30;

SELECT student_id, full_name, sex, point
FROM Student;

SELECT full_name, date_of_birth, sex, point
FROM Student
WHERE point >= 80;
