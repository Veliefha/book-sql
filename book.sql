CREATE DATABASE BookStore
USE BookStore
CREATE TABLE book(
ID INT IDENTITY(1,1) PRIMARY KEY,
Title VARCHAR(100) NOT NULL,
Author VARCHAR(50) NOT NULL,
Price INT DEFAULT 0 CHECK(Price>=0 AND Price<=200) NOT NULL,
[PageCount] INT DEFAULT 0 CHECK (PageCount>=0) NOT NULL,
Genre VARCHAR(20) DEFAULT 'Dram' NOT NULL,
ReleaseYear INT NOT NULL

);
ALTER TABLE book
ADD Language VARCHAR;
ALTER TABLE book
DROP COLUMN Language;
INSERT INTO book( Title, Author, Price,[PageCount], Genre, ReleaseYear) VALUES
('Crime and punishment','Dostoyevsky',18,576,'psychologial',1866),
('Anna Karenina', 'Tolstoy', 30, 864, 'dram',1877),
('1984', 'George Orwell',20,328,'political' ,1949),
('Pride and prejudice','Jane Austen',20,432, 'romance',1813),
('Martin Eden', 'Jack London',20,352,'dram',1909),
('Matilda', 'Roald Dahl',18,240,'children', 1988);
UPDATE book
SET Price=29
WHERE ID=2;
DELETE FROM book
WHERE ID=3;
SELECT * FROM book;
SELECT Title, Author FROM book;
Select *
FROM book 
WHERE Price>=20;
SELECT *
FROM book
WHERE Genre='dram';
SELECT *
FROM book
WHERE ReleaseYear<=2010;
SELECT *
FROM book
WHERE Price BETWEEN 10 AND 30;
SELECT *
FROM book
WHERE PageCount<=100 AND Price>=15;
SELECT *
FROM book
WHERE Author LIKE 'J%';
SELECT *
FROM book
WHERE Title LIKE '%and%';
SELECT *
FROM book
WHERE Genre='psychologial'
OR Genre='dram';
SELECT *
FROM book
WHERE ReleaseYear>=1950 
AND [PageCount]>=200;
SELECT *
FROM book
WHERE Price IN (10,20,30);
SELECT *
FROM book
ORDER BY Price ASC;
SELECT *
FROM book
ORDER BY PageCount DESC;
SELECT MAX(Price)
FROM book;
SELECT MIN(PageCount)
FROM book;
SELECT COUNT(*)
FROM book;
SELECT AVG(Price)
FROM book;