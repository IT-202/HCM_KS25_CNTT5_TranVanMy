use BookStoreDB ;
CREATE TABLE Category (
		category_id INT AUTO_INCREMENT PRIMARY KEY ,
        category_name VARCHAR(100) NOT NULL ,
        description VARCHAR(255) 
);

CREATE TABLE Book (
		category_id INT ,
		book_id INT AUTO_INCREMENT PRIMARY KEY ,
        title VARCHAR(150) NOT NULL ,
        status INT DEFAULT 1 ,
        publish_date DATE ,
        price DECIMAL(19,4) ,
        FOREIGN KEY (category_id) REFERENCES Category(category_id) ON DELETE CASCADE
        
);

CREATE TABLE BookOrder(
		order_id INT AUTO_INCREMENT PRIMARY KEY ,
        customer_name VARCHAR(255) NOT NULL ,
        book_id INT ,
        order_date DATE DEFAULT (CURRENT_DATE),
        delivery_date DATE ,
        FOREIGN KEY (book_id) REFERENCES Book(book_id) ON DELETE CASCADE



);
-- CÂU 2

-- 1
ALTER TABLE Book 
ADD COLUMN author_name VARCHAR(100) NOT NULL ;
-- 2
ALTER TABLE BookOrder 
MODIFY COLUMN customer_name VARCHAR(200) ;
-- 3
ALTER TABLE BookOrder 
ADD CONSTRAINT chk_delivery_date 
CHECK(delivery_date >= order_date);


-- CÂU 3 

-- 1 
INSERT INTO Category 
VALUES  
(1,'IT & Tech','Sách lập trình'),
		(2,'Business','Sách kinh doanh'),
		(3,'Novel','Tiểu thuyết');
        
INSERT INTO Book (book_id, title, status, publish_date, price, category_id, author_name)
VALUES
(1, 'Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
(2, 'Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
(3, 'JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
(4, 'Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');


INSERT INTO BookOrder
(order_id, customer_name, book_id, order_date, delivery_date)
VALUES
(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
(103, 'Le Hoang Yen', 4, '2025-03-12', NULL);

-- 2 
UPDATE Book 
SET price = price + 50000 
WHERE category_id = 1 ;

UPDATE BookOrder 
SET delivery_date = '2025-12-31' 
WHERE delivery_date IS NULL ;

-- 3 
DELETE FROM BookOrder
WHERE order_date < '2025-02-01' ;

-- CÂU 4
-- case & as
SELECT title , author_name , 
		CASE 
		
        WHEN status = 1 THEN 'Còn hàng'
        WHEN status = 0 THEN 'Hết hàng'
        ELSE 'Không có trang thái'
        
		END AS status_name 
        
FROM Book;

-- hàm hệ thống
SELECT 
    UPPER(title) AS title_upper,
    TIMESTAMPDIFF(YEAR, publish_date, CURDATE()) AS published_years
FROM Book;


-- inner join 
SELECT b.title , 
		b.price , 
        c.category_name 
FROM Book b
JOIN Category c 
ON b.category_id = c.category_id ;

-- order by & limit 
SELECT * FROM Book 
ORDER BY price DESC 
LIMIT 2 ;

-- group by & having 
SELECT 
    c.category_name,
    COUNT(b.book_id) AS total_books
FROM Category c
INNER JOIN Book b
ON c.category_id = b.category_id
GROUP BY c.category_name
HAVING COUNT(b.book_id) >= 2;

-- scalar subquery
SELECT 
    title,
    price
FROM Book
WHERE price > (
    SELECT AVG(price)
    FROM Book
);

-- in operator subquery 
SELECT *
FROM Book
WHERE book_id IN (
    SELECT book_id
    FROM BookOrder
);

-- correlated subquery 
SELECT 
    b1.title,
    b1.price,
    b1.category_id
FROM Book b1
WHERE b1.price = (
    SELECT MAX(b2.price)
    FROM Book b2
    WHERE b1.category_id = b2.category_id
);





