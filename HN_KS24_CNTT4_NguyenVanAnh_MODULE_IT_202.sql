create database Exam_Practice;
use Exam_Practice;
create table Reader (
    reader_id INT AUTO_INCREMENT PRIMARY KEY,
    reader_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    register_date DATE DEFAULT (CURRENT_DATE)
);
create table  Book (
    book_id INT PRIMARY KEY,
    book_title VARCHAR(150) NOT NULL,
    author VARCHAR(100),
    publish_year INT CHECK (publish_year >= 1900)
);
create table Borrow (
    reader_id INT,
    book_id INT,
    borrow_date DATE DEFAULT (CURRENT_DATE),
    return_date DATE CHECK (return_date IS NULL OR return_date >= borrow_date),
    PRIMARY KEY (reader_id, book_id),
    FOREIGN KEY (reader_id) REFERENCES Reader(reader_id),
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);

-- Câu 2 thêm cột email vào trong bảng Reader
ALTER TABLE Reader
ADD email VARCHAR(100) UNIQUE;
ALTER TABLE Book
MODIFY author VARCHAR(150);

-- Câu 3 thêm dữ liệu vào trong bảng rồi filler ra theo đúng yêu cầu của đề bài

INSERT INTO Reader ( reader_name, phone, email, register_date)
VALUES
('Nguyễn Văn An', '0901234567', 'an.nguyen@gmail.com', '2024-09-01'),
('Trần Thị Bình', '0912345678', 'binh.tran@gmail.com', '2024-09-05'),
('Lê Minh Châu', '0923456789', 'chau.le@gmail.com', '2024-09-10');


INSERT INTO Book
VALUES
(101, 'Lập trình C căn bản', 'Nguyễn Văn A', 2018),
(102, 'Cơ sở dữ liệu', 'Trần Thị B', 2020),
(103, 'Lập trình Java', 'Lê Minh C', 2019),
(104, 'Hệ quản trị MySQL', 'Phạm Văn D', 2021);


INSERT INTO Borrow
VALUES
(1, 101, '2024-09-15', NULL),
(1, 102, '2024-09-15', '2024-09-25'),
(2, 103, '2024-09-18', NULL);

-- Cập nhật return_date cho reader_id = 1

UPDATE Borrow
SET return_date = '2024-09-30'
WHERE reader_id = 1 AND book_id = 101;

UPDATE Book
SET publish_year = 2023
WHERE publish_year >= 2021;

DELETE FROM Borrow
WHERE borrow_date < '2024-09-18';

-- truy vấn 3 bảng
SELECT 
	r.reader_id,
    r.reader_name,
    r.phone,
    b.book_title,
    br.borrow_date,
    br.return_date
FROM Borrow br
JOIN Reader r ON br.reader_id = r.reader_id
JOIN Book b ON br.book_id = b.book_id;

SELECT * FROM exam_practice.reader;
SELECT * FROM exam_practice.book;













