CREATE DATABASE hackathon;
USE hackathon;


CREATE TABLE Users (
	user_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Categories (
	category_id VARCHAR(5) PRIMARY KEY NOT NULL,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Books (
	book_id VARCHAR(5) PRIMARY KEY NOT NULL,
    tilte VARCHAR(100) NOT NULL UNIQUE,
    category_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Categories (category_id),
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE Borrows (
	borrow_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    user_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    book_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    status VARCHAR(20) NOT NULL,
    borrow_date DATE
);

INSERT INTO Users
VALUES 
('U01', 'Nguyễn Văn An', 'a@m.com', 0912345678 ),
('U02', 'Trần Thị Bích', 'b@m.com', 0923456789),
('U03', 'Lê Hoàng Minh', 'mi@m.com', 0934567890),
('U04', 'Phạm Thu Hà', 'h@m.com', 0945678901),
('U05', 'Võ Quốc Huy', 'hu@m.com', 0956789012);

INSERT INTO Categories 
VALUES
('C01', 'IT'),
('C02', 'Literature'),
('C03', 'Science'),
('C04', 'History');

INSERT INTO Books
VALUES
('B01', 'Clean Code' , 'C01', 250000.00, 10),
('B02', 'Design Patterm', 'C01', 300000.00, 5),
('B03', 'Tat Den', 'C02', 50000.00, 20),
('B04', 'Universe', 'C03', 150000.00, 8),
('B05', 'Sapiens', 'C04', 200000.00, 15);

INSERT INTO Borrows(borrow_id,user_id,book_id,borrow_date,status)
VALUES 
(1,'U01', 'B01', '2025-10-01', 'Borrowing'),
(2,'U02', 'B03', '2025-10-02', 'Returned'),
(3,'U01', 'B02', '2025-10-03', 'Returned'),
(4,'U04', 'B05', '2025-10-04', 'Lost'),
(5,'U05', 'B01', '2025-10-05', 'Borrowing');
SET SQL_SAFE_UPDATES = 0;
-- cau3
UPDATE Books 
SET stock = stock +10,
	price = price * 1.05
WHERE tilte = 'Sapiens';
-- cau 4
UPDATE Users
SET phone = '0999999999'
WHERE user_id = 'U03';
-- cau5 
DELETE FROM Borrows
WHERE status = 'Returned' AND borrow_date < '2025-10-03';
-- cau 6
SELECT book_id,tilte,price
FROM Books 
WHERE price BETWEEN 100000 AND 2500000 AND stock > 0;
-- cau7
SELECT full_name, email
FROM Users 
WHERE full_name LIKE 'Nguyễn%';
-- cau 8
SELECT borrow_id,user_id, borrow_date
FROM Borrows
ORDER BY borrow_date DESC;
-- Cau 9
SELECT book_id, tilte, price
FROM Books 
ORDER BY price DESC
LIMIT 3;
-- Cau 10
SELECT tilte,stock
FROM Books 
LIMIT 2 OFFSET 2;
-- Cau 11
SELECT 
	br.borrow.id,
    br.full_name,
    br.tilte,
    br.borrow_date
FROM Borrows br
JOIN Users u ON br.user_id = u.user_id
JOIN Books b ON br.book_id = b.book_id
WHERE br.status = 'Borrowing';
-- Cau 12
SELECT c.category_name,b.tilte
FROM Categories c
LEFT JOIN Books b ON c.category_id = b.category_id;
-- cau 13
SELECT status,COUNT(borrow_id) AS Total_Borrows
FROM Borrows
GROUP BY status;