CREATE DATABASE IF NOT EXISTS BookStoreDB;
USE BookStoreDB;

CREATE TABLE categories (	
	category_id INT PRIMARY KEY AUTO_INCREMENT,
	category_name VARCHAR(100) NOT NULL,
	category_desc VARCHAR(255)
);

CREATE TABLE books (
	book_id INT PRIMARY KEY AUTO_INCREMENT,
	title VARCHAR(150) NOT NULL,
	book_status INT DEFAULT 1,
	publish_date DATE,
	price DECIMAL (15, 2) CHECK ( price >= 0),
	category_id INT,
	FOREIGN KEY (category_id) REFERENCES categories (category_id)
);

CREATE TABLE bookorders (
	order_id INT PRIMARY KEY AUTO_INCREMENT,
	customer_name VARCHAR(100) NOT NULL,
	book_id INT,
    FOREIGN KEY (book_id) REFERENCES books (book_id) ON DELETE CASCADE,
	order_date DATE DEFAULT (CURRENT_DATE),
	delivery_date DATE
);

ALTER TABLE books
ADD COLUMN author_name VARCHAR(100) NOT NULL;

ALTER TABLE bookorders 
MODIFY COLUMN customer_name VARCHAR(200);

ALTER TABLE bookorders 
ADD CONSTRAINT fk_delivery_date 
CHECK ( delivery_date >= order_date);

INSERT INTO categories (category_name, category_desc)
VALUES     ('IT & Tech', 'Sách lập trình'),
		   ('Business', 'Sách kinh doanh'),
           ('Novel', 'Tiểu thuyết');

INSERT INTO books (title, book_status, publish_date, price, category_id, author_name)
VALUES     ('Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
		   ('Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
           ('JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
           ('Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');
		   
INSERT INTO bookorders 
VALUES     (101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
           (102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
           (103, 'Le Hoang Yen', 4, '2025-03-12', NULL);	

UPDATE books
SET price = price + 50000
WHERE category_id = 1;

UPDATE bookorders 
SET delivery_date = '2025-12-31'
WHERE delivery_date IS NULL LIMIT 10;

DELETE FROM bookorders 
WHERE order_date < '2025-02-01' LIMIT 10;

SELECT title, author_name,
	CASE 
		WHEN book_status = 1 THEN 'Còn hàng'
        WHEN book_status = 0 THEN 'Hết hàng'
        ELSE 'Unknown'
	END AS book_status
FROM books;

SELECT UPPER(title) AS title_uppercase, 
TIMESTAMPDIFF(YEAR, publish_date, CURDATE()) AS years_since_published
FROM books;

SELECT b.title, b.price, c.category_name
FROM books b
INNER JOIN categories c 
ON b.category_id = c.category_id;

SELECT * 
FROM books 
ORDER BY price DESC 
LIMIT 2;

SELECT c.category_name, COUNT(b.book_id) AS total_books
FROM categories c
JOIN books b 
ON c.category_id = b.category_id
GROUP BY c.category_name
HAVING COUNT(b.book_id) >= 2;

SELECT * FROM books 
WHERE price > (SELECT AVG(price) FROM books);

SELECT * FROM books 
WHERE book_id IN (
    SELECT DISTINCT book_id 
    FROM bookorders
);

SELECT *
FROM books b1
WHERE price = (
    SELECT MAX(price)
    FROM books b2
    WHERE b2.category_id = b1.category_id
);